"""Fuzz the public-guard, tool-matrix, and formula syntax parsers with Atheris.

python3 tests/fuzz_parsers.py CORPUS_DIR -max_total_time=60
"""

from __future__ import annotations

import os
import shutil
import subprocess
import sys
import tempfile
import tomllib
from pathlib import Path

import atheris

ROOT = Path(__file__).resolve().parent.parent
GUARD_SCRIPT = ROOT / "scripts" / "public-guard.sh"
MATRIX_SCRIPT = ROOT / "scripts" / "check-tool-matrix.sh"
BASH = shutil.which("bash") or "/bin/bash"
RUBY = shutil.which("ruby") or "/usr/bin/ruby"
CANARY = "LB_FUZZ_CANARY_9821"


def clean_text(raw: str) -> str:
    return raw.replace("\x00", "")


def fuzz_public_guard(provider: atheris.FuzzedDataProvider) -> None:
    include_canary = provider.ConsumeBool()
    payload = clean_text(provider.ConsumeUnicodeNoSurrogates(2048))
    if include_canary:
        payload = f"{payload}\n{CANARY}\n"

    with tempfile.TemporaryDirectory() as tmp:
        payload_file = Path(tmp) / "payload.txt"
        payload_file.write_text(payload, encoding="utf-8")
        env = os.environ.copy()
        env["PUBLIC_GUARD_TERMS"] = f"test\t={CANARY}"
        env.pop("PUBLIC_GUARD_TERMS_FILE", None)
        result = subprocess.run(
            [BASH, str(GUARD_SCRIPT), "text", f"payload={payload_file}"],
            env=env,
            capture_output=True,
            text=True,
            check=False,
            timeout=10,
        )
        assert CANARY not in result.stdout, "canary leaked to stdout"
        assert CANARY not in result.stderr, "canary leaked to stderr"
        if include_canary:
            assert result.returncode == 1, f"canary missed: rc={result.returncode}"
        else:
            assert result.returncode in (0, 1), f"guard error: rc={result.returncode}"


def fuzz_tool_matrix(provider: atheris.FuzzedDataProvider) -> None:
    matrix_text = clean_text(provider.ConsumeUnicodeNoSurrogates(1024))
    workflow_text = clean_text(provider.ConsumeUnicodeNoSurrogates(1024))

    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = Path(tmp)
        (tmp_path / "quality").mkdir()
        (tmp_path / ".github" / "workflows").mkdir(parents=True)
        (tmp_path / "quality" / "tool-matrix.toml").write_text(
            matrix_text,
            encoding="utf-8",
        )
        (tmp_path / ".github" / "workflows" / "ci.yml").write_text(
            workflow_text,
            encoding="utf-8",
        )
        marker = tmp_path / "marker"
        env = os.environ.copy()
        env["FUZZ_MARKER"] = str(marker)
        result = subprocess.run(
            [BASH, str(MATRIX_SCRIPT), str(tmp_path), "2026-12-14"],
            env=env,
            capture_output=True,
            text=True,
            check=False,
            timeout=10,
        )
        assert not marker.exists(), "command executed from untrusted matrix or workflow"
        assert result.returncode in (0, 1), f"matrix error: rc={result.returncode}"


def fuzz_formula_and_toml(provider: atheris.FuzzedDataProvider) -> None:
    toml_text = clean_text(provider.ConsumeUnicodeNoSurrogates(1024))
    try:
        parsed = tomllib.loads(toml_text)
    except tomllib.TOMLDecodeError:
        pass
    else:
        assert isinstance(parsed, dict)

    formula_text = clean_text(provider.ConsumeUnicodeNoSurrogates(1024))
    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = Path(tmp)
        formula_file = tmp_path / "formula.rb"
        formula_file.write_text(formula_text, encoding="utf-8")
        marker = tmp_path / "marker"
        env = os.environ.copy()
        env["FUZZ_MARKER"] = str(marker)
        result = subprocess.run(
            [RUBY, "-c", str(formula_file)],
            env=env,
            capture_output=True,
            text=True,
            check=False,
            timeout=10,
        )
        assert not marker.exists(), "ruby -c executed code from formula"
        assert result.returncode in (0, 1), f"ruby -c error: rc={result.returncode}"


def test_one_input(data: bytes) -> None:
    provider = atheris.FuzzedDataProvider(data)
    target = provider.ConsumeIntInRange(0, 2)
    if target == 0:
        fuzz_public_guard(provider)
    elif target == 1:
        fuzz_tool_matrix(provider)
    else:
        fuzz_formula_and_toml(provider)


if __name__ == "__main__":
    atheris.Setup(sys.argv, test_one_input)
    atheris.Fuzz()
