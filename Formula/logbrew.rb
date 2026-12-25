class Logbrew < Formula
  desc "CLI and MCP server for LogBrew errors, logs, traces, metrics, and analytics"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.101/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "90e5fa66a19b8c89067e70c087b0938824fd0b107fd13d020f91906af4f08f17"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.101/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0f127603c0f46c239e1d0dd39defb82c445f6caa8444c2bc01f20c7f61bcb3d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.101/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a84e565e0a49306451314b80e663f846bbb78a8ff00431130979f0a9ed50e28d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.101/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e3799164561c5af8c906871f4dccfb3082c9181844ce6bc5c55c24fe045faf5a"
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
