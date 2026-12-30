class ZoomCli < Formula
  desc "CLI for Zoom"
  homepage "https://github.com/rvben/zoom-cli"
  version "0.2.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.11/zoom-cli-v0.2.11-aarch64-apple-darwin.tar.gz"
      sha256 "7d78c730888b8dc22f5315490a5dde3b6a56f846476162247d05e9d68477e3f4"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.11/zoom-cli-v0.2.11-x86_64-apple-darwin.tar.gz"
      sha256 "f1e83714614a470231b576e79776f03cfc496f00a9011f31514b992233d21882"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.11/zoom-cli-v0.2.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb59e78f2fb9553ce9106e5e8c5104d0754f044785a512edd99c731d4a04e006"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.11/zoom-cli-v0.2.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0135debd1a8bd0d41dc7cce84d6c25e8f28ad0c8d49e43b1381f1a28e9b8986a"
    end
  end

  def install
    bin.install "zoom"
  end

  test do
    system "#{bin}/zoom", "--version"
  end
end
