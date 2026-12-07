class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.18.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.10/upd-v0.18.10-aarch64-apple-darwin.tar.gz"
      sha256 "ee0bd6f23cdd8a3723456e0242b126af8ad0fe30371d12accbc3a0a43a4a3b1a"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.10/upd-v0.18.10-x86_64-apple-darwin.tar.gz"
      sha256 "052da80be882609779e3b21c28b34e44763596d993ed7be71a3feaa45bdc4aea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.10/upd-v0.18.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5536357fae04c42f1fc0bc058f0887bac278e479fdcf69785d9e5ae9599cab7"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.10/upd-v0.18.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b650e271aafc865a5f30e8ab90a8c8686e8cd642b5263435eed920e43652297"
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
