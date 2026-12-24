class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.13/husker-v0.5.13-aarch64-apple-darwin.tar.gz"
      sha256 "0b5bcac3e68677bce6b1d2ff4580b0ad125d94ca120100d0f8f7153b0ac3a312"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.13/husker-v0.5.13-x86_64-apple-darwin.tar.gz"
      sha256 "8d8f60173b6c3e494e70b6a8c1c55250eb5a28f0b1e7cd99a356e9e75e4e19fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.13/husker-v0.5.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7520213e8caac58260e84b2ff367e4aec6958cd8654229401a9c14e30720946e"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.13/husker-v0.5.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e56a0fe08677fa03b490e8cabcfae7719f5f580f842ad3497a9d8666ef305ddf"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
