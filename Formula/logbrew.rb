class Logbrew < Formula
  desc "Developer-first observability command-line interface"
  homepage "https://logbrew.co"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.99/logbrew-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e3d9e93e7221a2b8a5f649b9793ed290f849cf17f62ce8f11686334c60adf4a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.99/logbrew-cli-x86_64-apple-darwin.tar.xz"
      sha256 "4bf23c7201f37f7dbce38e6250279e9aeb8f0a00d9d6c08b9d9c435d9a1f9477"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.99/logbrew-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ce8fcba787359986e9b32781ec1cb84e44da07883ba8e4db904ec9d2fc2f2c47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LogBrewCo/cli/releases/download/v0.1.99/logbrew-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "80a52b010afe1a85d36a9098a77e6d4e1d2dfe4462f966537af5062158242768"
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
