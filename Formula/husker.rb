class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.3/husker-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "cae3e441ac3a85e9e95b9bd15948c41f7f935f2d817e8245f12216fb5f6b9e8a"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.3/husker-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "eba5c5c9d48bfd3693f264b23cc7a6303737d0abbaaeb7b1e708f33739098d7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.3/husker-v0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6012f7b2f29e6fb928d48908f2257509946e154aa0cb6c82c56b5592561f391a"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.3/husker-v0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f25cf253d66999d9422f76cf5098cee15c140d77cf7ec51418ec97a588cb20e"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
