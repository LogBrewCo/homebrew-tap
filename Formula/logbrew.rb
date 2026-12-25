class Logbrew < Formula
  desc "CLI and MCP server for LogBrew errors, logs, traces, metrics, and analytics"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.102/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a66970510ced17d4b834c426ba31ce2fb25e3d62aaa19b734292d7eab9a36779"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.102/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "564b04052ccb553f4b5525e291ae1e9c9f37db10716a38501b66fb5f00352ce0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.102/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "10b667f109e5fbdec39e34ef3986fac7d942c90bc432ecab2973fcb32a53cdaf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.102/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "349d0d69d512fe0388be1e04dadf3113f8fdfcc1e1edfc2ccdf879383dc79c17"
    end
  end
  license "MIT"

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "logbrew"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "logbrew"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "logbrew"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "logbrew"
    end

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/logbrew version")
  end
end
