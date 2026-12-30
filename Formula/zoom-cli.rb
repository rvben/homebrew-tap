class ZoomCli < Formula
  desc "CLI for Zoom"
  homepage "https://github.com/rvben/zoom-cli"
  version "0.2.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.13/zoom-cli-v0.2.13-aarch64-apple-darwin.tar.gz"
      sha256 "4a3d66378b776ca77ae4a16aef87527e1b1f030589cb5d8ab409d40a8392ba9c"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.13/zoom-cli-v0.2.13-x86_64-apple-darwin.tar.gz"
      sha256 "3b6412b3df2eb41d175bf0ecf2888d35e0cb2649d8fc11202af678088e0c058c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.13/zoom-cli-v0.2.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c80c047850144376c0ca439d1732c7dcf3837f39ce85912a8611f3b427d8b3c"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.13/zoom-cli-v0.2.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bcf98f6cd9af9f274bb6b5f49fd27d89ddfcece12e6d0e6edadfbe30ef51fc22"
    end
  end

  def install
    bin.install "zoom"
  end

  test do
    system "#{bin}/zoom", "--version"
  end
end
