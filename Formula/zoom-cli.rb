class ZoomCli < Formula
  desc "CLI for Zoom"
  homepage "https://github.com/rvben/zoom-cli"
  version "0.2.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.10/zoom-cli-v0.2.10-aarch64-apple-darwin.tar.gz"
      sha256 "f006c4a5f05c47f2c10876179ff763007b922f2fbbd034daa49077934df81642"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.10/zoom-cli-v0.2.10-x86_64-apple-darwin.tar.gz"
      sha256 "6526fa3b2fcac28689be0bcb458d847f4f4530eb9cf9587865a51dd6a5abb179"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.10/zoom-cli-v0.2.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d191c321ab3df8ec78eac6cb023f01ef2b1ac4d480c9bc6f3cec6e00d574400d"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.10/zoom-cli-v0.2.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc31053e0c1d8b83bd20d892729087283ad92188e376305952b04cc359b25b9e"
    end
  end

  def install
    bin.install "zoom"
  end

  test do
    system "#{bin}/zoom", "--version"
  end
end
