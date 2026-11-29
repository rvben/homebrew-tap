class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.4.59"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.59/husker-v0.4.59-aarch64-apple-darwin.tar.gz"
      sha256 "97f57b75e02b31df168ff2c3ec817911d236066f17db0915854b6ff65af7621a"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.59/husker-v0.4.59-x86_64-apple-darwin.tar.gz"
      sha256 "8f7fed5540022d3a62f8c3686926e1cf1c4d0d626a07f903b9884d6e91c4b827"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.59/husker-v0.4.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d337a6215a87087aafa7a78afd0e33cbb4ada887741436b55c2760e9f38ffabb"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.59/husker-v0.4.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06836872bb66e2e37fc2ef3d9b730367b17987099c58b4a72520547bf21bc9d4"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
