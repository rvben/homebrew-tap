class Proxctl < Formula
  desc "CLI for Proxmox VE"
  homepage "https://github.com/rvben/proxctl"
  version "0.2.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/proxctl/releases/download/v0.2.12/proxctl-v0.2.12-aarch64-apple-darwin.tar.gz"
      sha256 "85c3dbf34ee57b6c83a5ab62e6da183fc26a1fe1622f9b8dfbbd8e57989d8575"
    else
      url "https://github.com/rvben/proxctl/releases/download/v0.2.12/proxctl-v0.2.12-x86_64-apple-darwin.tar.gz"
      sha256 "752a43f9c45b3ceaf9d2effb18e7162361aaa0fde739b1eb2b7ffc8a9de1dba4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/proxctl/releases/download/v0.2.12/proxctl-v0.2.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d43de7222845ad80db73b13c05ab3743dace6ab548912526c9b1241890d9acac"
    else
      url "https://github.com/rvben/proxctl/releases/download/v0.2.12/proxctl-v0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a210915e96679b7ab26ca3f47a4ac24d73ea5874c200df2327d5e2fc139a940"
    end
  end

  def install
    bin.install "proxctl"
  end

  test do
    system "#{bin}/proxctl", "--version"
  end
end
