class Logbrew < Formula
  desc "Developer-first observability command-line interface"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.98/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "1496b8c5afbbb887b15ce7bcfb0562191148caf96f647b4cc3c8a9bb00e40487"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.98/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "af8d81490a7c9a4e580d083948d6802a93b4f4b5630d2fa006e43a67cd2f90c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.98/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "338ff1f62a86fb46c72871833287518fecd926ba7aad3d5a75f50e047b5c7a79"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.98/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "62d0fe7685b07c664e5dd17690e4d8c8301f1ad6743e737f753e4e502cb73553"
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
