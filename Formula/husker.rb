class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.5/husker-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "d7f10acd981789cf18c3c081b31f38130d6118a5697caafff2f9e2ddc82d783d"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.5/husker-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "b0790e2ef388663c5ac647732f038cff846bd21afaf0a4d6596a88da96157ab7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.5/husker-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b05981f449b1f85d36b1f8959e1f901abacad99be24843ddc0e6a90c59199d5"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.5/husker-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6f0b34a110005b3b99324297c665b2c8e61c4750aea323751fb56c3a1917abc"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
