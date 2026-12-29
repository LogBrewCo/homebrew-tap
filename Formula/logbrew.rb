class Logbrew < Formula
  desc "CLI and MCP server for LogBrew errors, logs, traces, metrics, and analytics"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.103/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4a0f36ce450e41e8f9f370c169521905c14fee6e458cc04ec9f73a7df3be9e53"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.103/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "04a21be002748c5fd568d64dfc19aa3c23058d712ed0987bff326e94f752cd59"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.103/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f3485efb94506b5421b6d1b95277e65cb8a26b71a27c5606b556c8c2deb4312e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.103/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4115373d3cd27592a224b726cbbf220cd1b6e08fb8816469c63e75c2ff38f5df"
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
