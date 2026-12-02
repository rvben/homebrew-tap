class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.4.63"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.63/husker-v0.4.63-aarch64-apple-darwin.tar.gz"
      sha256 "ceedfcb13246e183b8f3b1dcb70a04b61758597edefc93f9a3fdde5cc3bde2be"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.63/husker-v0.4.63-x86_64-apple-darwin.tar.gz"
      sha256 "64610d5db632b8f6ad9472ea5d7cabe7966ff588ddafac65228a74a21c1a5ec9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.63/husker-v0.4.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88fa884e49d9d3a9ea60222665ad9296515db9c3ac28e3866e14c1a203e51664"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.63/husker-v0.4.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3809c4a5fa35e89044f52acdf189d6f7a745da7a9898b7cbefda2c8ded1dd22d"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
