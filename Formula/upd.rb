class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.18.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.13/upd-v0.18.13-aarch64-apple-darwin.tar.gz"
      sha256 "6c19d53cbe82f3cfa2a3c019f4e9f99589169dc07c90b22778c6ee46bba4f489"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.13/upd-v0.18.13-x86_64-apple-darwin.tar.gz"
      sha256 "fb9748275ce3f10084e34cf1a013aaaf4fdb81517d71749963ee2bbcc3cd4cec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.13/upd-v0.18.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "941adc4241842a34392fba7b1d39af20eae7c43c5baa749a7561a3e1ad5ccb84"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.13/upd-v0.18.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87f3b20e657f472a7bfa69c3f169c1cb0663ce5295645ff369d6d1ed8425ef26"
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
