class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.4.60"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.60/husker-v0.4.60-aarch64-apple-darwin.tar.gz"
      sha256 "655a4851b2a10fe90d6709baaa0feae87902d943f4a47ed6a8b28cb48a38a478"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.60/husker-v0.4.60-x86_64-apple-darwin.tar.gz"
      sha256 "5f8ddcc73a4e2410f33aff9fde25dc5322be6a0cf476f1b56e205b03f7d7220f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.60/husker-v0.4.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1351689d4f4f2d016376af8d361c4515dae67701e5dcb8427f90447d10d218b5"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.60/husker-v0.4.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "794452f0f6c299165216ba3fe1d3f9590e01074461efed4a7045a84ec2c2453b"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
