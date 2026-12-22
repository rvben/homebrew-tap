class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.7/husker-v0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "ae28f2c470a538185ee93d98da3cc4d9cffc98dddc36db5477adb7f366dcb4f0"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.7/husker-v0.5.7-x86_64-apple-darwin.tar.gz"
      sha256 "24f05ed5865758dc71e3ec931b5ecdb5691d2bea047017286f34d180f18ee5a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.7/husker-v0.5.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47f05b8caa4548c128fba3a708261b40fd9bcc0b205a373b6690d8e577c9620e"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.7/husker-v0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fa6b14857e3e3ec9e98838ac30d626d30b75c2ac81dd00faea44d4447ac5948"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
