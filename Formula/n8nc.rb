class N8nc < Formula
  desc "CLI for n8n workflow automation"
  homepage "https://github.com/rvben/n8nc"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.6.1/n8nc-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "a81a85f826af7571b6cff221f51120359aa7f516ebaf60218b44558e7e05056b"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.6.1/n8nc-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "d0a766d27959519f37f195283e7830b376ffd7f69fab95ddfc3970058e78026d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.6.1/n8nc-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0a2df5433e5ed84a13f6f6dcd7de88d4194a573a1333cb5071fb6c4f0fb785d"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.6.1/n8nc-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56c3df3539d83c98d8be72d98abb631be63ca6b1068c3c533a7accd668667530"
    end
  end

  def install
    bin.install "n8nc"
  end

  test do
    system "#{bin}/n8nc", "--version"
  end
end
