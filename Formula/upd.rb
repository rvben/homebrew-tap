class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.19.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.2/upd-v0.19.2-aarch64-apple-darwin.tar.gz"
      sha256 "7b30b7e9b6eeab8554a4f1fff9ac5e7c80cec1f73cc0c146fcb5e80f1a3c0c79"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.2/upd-v0.19.2-x86_64-apple-darwin.tar.gz"
      sha256 "83b299c7ecc55b2402d8c8d842dda27b43fbce81bd10b6a8d5d0953bc644fbb1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.2/upd-v0.19.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abc60102214a9b0355b373b55698f60e00d8e7a53d7550a4103bf6b614e0dfa0"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.2/upd-v0.19.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2dca20e2ccc1ce92d70f0c4423ada84e1aca3b762ecb3b7fc4f4ddd61c9f8467"
    end
  end

  def install
    bin.install "upd"
    bin.install_symlink "upd" => "upd-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/upd --version")
    assert_match version.to_s, shell_output("#{bin}/upd-cli --version")
    assert_match "Usage:", shell_output("#{bin}/upd --help")
  end
end
