class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.4.62"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.62/husker-v0.4.62-aarch64-apple-darwin.tar.gz"
      sha256 "cef75757e15c8279a4c9eac41b032497cad60593b0547649a96ab23d95a37a94"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.62/husker-v0.4.62-x86_64-apple-darwin.tar.gz"
      sha256 "fde67d2fb0661f6177dd35aabdf72e5ba8720b409921b278f7bf7df132086ebc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.62/husker-v0.4.62-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fce45ac35ca10f4cd388d8dd1950982c1cd33738a803f60ef75a258256fe400"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.62/husker-v0.4.62-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18b84a44dcba56bcd955397cda406425d325f6c3daa3c7b60909f8a72d606631"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
