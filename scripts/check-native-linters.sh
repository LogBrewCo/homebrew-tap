#!/usr/bin/env bash
# Runs pinned non-stylistic native linters and syntax checks: ruff for Python,
# tombi for TOML, ShellCheck for shell scripts, actionlint for GitHub Actions
# workflows, and ruby -c for Formula/logbrew.rb.
# Every downloaded archive is verified against its pinned SHA-256 digest before extraction.
set -euo pipefail

readonly ruff_version="0.17.7"
readonly tombi_version="1.12.0"
readonly actionlint_version="1.7.12"
readonly shellcheck_version="0.12.0"

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cache="${XDG_CACHE_HOME:-$HOME/.cache}/logbrew-native-linters"
work="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/native-linters.XXXXXX")"
trap 'rm -rf "$work"' EXIT
mkdir -p "$cache"

verify_sha256() {
  local digest="$1" file="$2"
  if command -v sha256sum >/dev/null 2>&1; then
    printf '%s  %s\n' "$digest" "$file" | sha256sum -c - >/dev/null 2>&1
  else
    printf '%s  %s\n' "$digest" "$file" | shasum -a 256 -c - >/dev/null 2>&1
  fi
}

download_and_verify() {
  local name="$1" url="$2" archive_name="$3" digest="$4"
  local archive="$cache/$archive_name"
  if [[ ! -f "$archive" ]]; then
    curl --proto '=https' --tlsv1.2 -fsSL --retry 3 -o "$archive.partial" "$url"
    mv "$archive.partial" "$archive"
  fi
  if ! verify_sha256 "$digest" "$archive"; then
    rm -f "$archive"
    printf 'native-linters: %s archive digest mismatch\n' "$name" >&2
    exit 2
  fi
  printf '%s\n' "$archive"
}

install_ruff() {
  local target digest archive
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) target="x86_64-unknown-linux-gnu" digest="1dedddb9cf7cf14b1e15192a5b8fc916a0fcab9517ada3a1a861f9cbcdd3a3cf" ;;
    Linux-aarch64 | Linux-arm64) target="aarch64-unknown-linux-gnu" digest="e89128ab7eee13d3d641b40098146ad7d4171f70bbb11a358838dc019a9dede3" ;;
    Darwin-arm64) target="aarch64-apple-darwin" digest="85eeaf4bebec0a151e030f923096612a2a4eb6b55c676a8842f407ad2fac5ccf" ;;
    Darwin-x86_64) target="x86_64-apple-darwin" digest="bc02f80afc48d0ff3d07c1eab066901f5119283eda815a315ac0c6cfbfb604a3" ;;
    *) printf 'native-linters: unsupported platform for ruff\n' >&2; exit 2 ;;
  esac
  archive="$(download_and_verify ruff \
    "https://github.com/astral-sh/ruff/releases/download/${ruff_version}/ruff-${target}.tar.gz" \
    "ruff-${ruff_version}-${target}.tar.gz" \
    "$digest")"
  tar -xzf "$archive" -C "$work" --strip-components=1 "ruff-${target}/ruff"
  printf '%s\n' "$work/ruff"
}

install_tombi() {
  local target digest archive
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) target="x86_64-unknown-linux-musl" digest="54dc0e8041b5e0cf4e8ad51687789a88c251cc478f299899bf0d2a2a7dc9b474" ;;
    Linux-aarch64 | Linux-arm64) target="aarch64-unknown-linux-musl" digest="cddbe3a4cf0ca32e1ad92041d5db28f27feb4403c784aca53e25bae5245179b3" ;;
    Darwin-arm64) target="aarch64-apple-darwin" digest="84b81a11b2ad176496d8e244aab65cc92643ca873d500d8e6a83052250e0c15a" ;;
    Darwin-x86_64) target="x86_64-apple-darwin" digest="52c17958abb5a445fd9d06544d4c0c617e927c753cd010b7feb55609003d6a17" ;;
    *) printf 'native-linters: unsupported platform for tombi\n' >&2; exit 2 ;;
  esac
  archive="$(download_and_verify tombi \
    "https://github.com/tombi-toml/tombi/releases/download/v${tombi_version}/tombi-cli-${tombi_version}-${target}.tar.gz" \
    "tombi-cli-${tombi_version}-${target}.tar.gz" \
    "$digest")"
  tar -xzf "$archive" -C "$work" --strip-components=1 "tombi-cli-${tombi_version}-${target}/tombi"
  printf '%s\n' "$work/tombi"
}

install_actionlint() {
  local target digest archive
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) target="linux_amd64" digest="8aca8db96f1b94770f1b0d72b6dddcb1ebb8123cb3712530b08cc387b349a3d8" ;;
    Linux-aarch64 | Linux-arm64) target="linux_arm64" digest="325e971b6ba9bfa504672e29be93c24981eeb1c07576d730e9f7c8805afff0c6" ;;
    Darwin-arm64) target="darwin_arm64" digest="aba9ced2dee8d27fecca3dc7feb1a7f9a52caefa1eb46f3271ea66b6e0e6953f" ;;
    Darwin-x86_64) target="darwin_amd64" digest="5b44c3bc2255115c9b69e30efc0fecdf498fdb63c5d58e17084fd5f16324c644" ;;
    *) printf 'native-linters: unsupported platform for actionlint\n' >&2; exit 2 ;;
  esac
  archive="$(download_and_verify actionlint \
    "https://github.com/rhysd/actionlint/releases/download/v${actionlint_version}/actionlint_${actionlint_version}_${target}.tar.gz" \
    "actionlint_${actionlint_version}_${target}.tar.gz" \
    "$digest")"
  tar -xzf "$archive" -C "$work" actionlint
  printf '%s\n' "$work/actionlint"
}

install_shellcheck() {
  local target digest archive
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) target="linux.x86_64" digest="11b3672390576d2dc9d7172d52d51a90f917100b07e0f840a1a96bcc6bc9294e" ;;
    Linux-aarch64 | Linux-arm64) target="linux.aarch64" digest="67c620344c90f87fe229844d537bc45499c9e6bb93efeb136d0ccf05b6f51aed" ;;
    Darwin-arm64) target="darwin.aarch64" digest="c014f7e5f766d68c9ce6f2cd322f8c2b7e531dc7ad7f008b30ec76b6d606a307" ;;
    Darwin-x86_64) target="darwin.x86_64" digest="5d7d970bb3b1f4bbc085bb832931732628969873df9e13678cd0204ab540fc65" ;;
    *) printf 'native-linters: unsupported platform for shellcheck\n' >&2; exit 2 ;;
  esac
  archive="$(download_and_verify shellcheck \
    "https://github.com/koalaman/shellcheck/releases/download/v${shellcheck_version}/shellcheck-v${shellcheck_version}.${target}.tar.gz" \
    "shellcheck-v${shellcheck_version}.${target}.tar.gz" \
    "$digest")"
  tar -xzf "$archive" -C "$work" --strip-components=1 "shellcheck-v${shellcheck_version}/shellcheck"
  printf '%s\n' "$work/shellcheck"
}

ruff_bin="$(install_ruff)"
tombi_bin="$(install_tombi)"
actionlint_bin="$(install_actionlint)"
shellcheck_bin="$(install_shellcheck)"

cd "$root"
"$ruff_bin" check tests

toml_files=()
while IFS= read -r path; do
  toml_files+=("$path")
done < <(find "$root" -name '*.toml' -not -path "$root/.git/*" | sort)
mkdir -p "$work/tombi-cache"
XDG_CACHE_HOME="$work/tombi-cache" "$tombi_bin" lint --offline --error-on-warnings "${toml_files[@]}"

shell_files=()
while IFS= read -r path; do
  shell_files+=("$path")
done < <(find "$root" -name '*.sh' -not -path "$root/.git/*" | sort)
"$shellcheck_bin" --external-sources --severity=info "${shell_files[@]}"

PATH="$work:$PATH" "$actionlint_bin"
ruby -c "$root/Formula/logbrew.rb" >/dev/null
