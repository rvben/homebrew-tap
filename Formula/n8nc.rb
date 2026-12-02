class N8nc < Formula
  desc "CLI for n8n workflow automation"
  homepage "https://github.com/rvben/n8nc"
  version "0.5.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.5.5/n8nc-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "ab9d5d4b6bac7c23c099eed41d8a98cffb27ef5a0b824e27e0d025a19dfd384b"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.5.5/n8nc-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "f106302689cf961052e70a0eedd9a2e6b927d129828f9cf169f0750b6ecc8022"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.5.5/n8nc-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5018feb06620d7d31777d8eda1bd3146171d4b92d3328a1581c3fbed9bd7af4a"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.5.5/n8nc-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9d46a6c28fef09b48e1a4e9a8a7559c290a89b43a923d4b6aa6989f97a3949e"
    end
  end

  def install
    bin.install "n8nc"
  end

  test do
    system "#{bin}/n8nc", "--version"
  end
end
