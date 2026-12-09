class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.4/husker-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "6f5cd5c1b7833bd77d7cc93899a7d004790e4e8b95c243308a29728cae8d5fa9"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.4/husker-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "ca89a23f4e5e7828f0aed0b66762e790e0a55267ee633c4688fb89ab5c24842c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.4/husker-v0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d5c4497331aa0825a1804d84228c3bdda8e45481659871ed71c8aa16418122c"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.4/husker-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d685638b2d56ef0c4fad80674a11e706726ba29666af16e8d40e7702869c1a67"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
