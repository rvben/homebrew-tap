class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.12/husker-v0.5.12-aarch64-apple-darwin.tar.gz"
      sha256 "e251965d073f4b50b931f94e58ca7ccb7e4e6e4b339ba69a00a27dd7eefa16c6"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.12/husker-v0.5.12-x86_64-apple-darwin.tar.gz"
      sha256 "e5c8ce3d72336daf4e053001e592cce8784e52e4e2e7acdbd87bf262cd1bb718"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.12/husker-v0.5.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7d4f1a6f8ea310247aff1fa079e98224fa95b511a8abfb3b5eddd1aca7048e9"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.12/husker-v0.5.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad457e903df2571449a89333a762f158f58a09fecedf5478b8e7923b48700e0d"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
