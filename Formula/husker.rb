class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.2/husker-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "d4d9330e8817f9cd1d014191e74c3b2825c03ea83333d563475fbcf7b90c426b"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.2/husker-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "254a1fe6ae4f28529521fc7e43888d8cc28c6fd73ca132c0d296319e5dac48bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.2/husker-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e98ea9fea7f7a4e31997a379e88f043c7ee3d5f8ed5cb16e50efeb1d7eb652fb"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.2/husker-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9549ed13808b2eb2d10307ef2056d1e299a9328019dd48d3e48c698509689729"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
