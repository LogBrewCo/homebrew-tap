class Logbrew < Formula
  desc "CLI and MCP server for LogBrew errors, logs, traces, metrics, and analytics"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.104/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "276ac5ef3c6e20a643c1f2bcb043417c46378bcd1023360656c67c429f43830d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.104/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ee2051efeedade3ef32d670ba00c9aec913416819aff6696916a9af6ad584df5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.104/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3323ae4d5d337c0cef5325531133849a86e7a2edc44870a28a24a18fa23bfed8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.104/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "03eb975342f45726c41e317d7d88800367653caa55bc33d6fa471363317ba971"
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
