class Logbrew < Formula
  desc "Developer-first observability command-line interface"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.100/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "b7afb784559a1efb3209d98fc0d199fa9b5e6d6c209592672d1d6a7e7a0f5e48"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.100/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a65ea74d4215ba454cf38123e94ab96abe2544721392bcfd66d42b1183d97bd2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.100/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "011b43f643c0f145efe353417835a677b9562c9d5166b79a01c2efec5cb884a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.100/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7e278fd24ce18e168b3f70037af15bb2a2c11c50387e2456870424fa9975c2bc"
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
