class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.14/husker-v0.5.14-aarch64-apple-darwin.tar.gz"
      sha256 "59a5084063e266e781d110de0a07024d0be95c40594b7b14c1c0b5dac5cdb5cc"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.14/husker-v0.5.14-x86_64-apple-darwin.tar.gz"
      sha256 "a32e38bdd5a7178090e45283a99c13128472a19fb4b3260b0db60ee334a8ebcc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.14/husker-v0.5.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bfbef8af89779beb2025ac5eb63f31ba78ecc5d66b2db177a438f7b4d1f1791"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.14/husker-v0.5.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92c4031d5cb8adb79a1a3f431a9bc877558e43ede9f30403c7aaeba37b0cc2f8"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
