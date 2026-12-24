class N8nc < Formula
  desc "CLI for n8n workflow automation"
  homepage "https://github.com/rvben/n8nc"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.6.0/n8nc-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8eb71e2909052b8a57dd61c702e353c6dddb6198507c86fe4362a1acc79ea798"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.6.0/n8nc-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "510da89149bbac891c70ec3ed0cd905afc9279203a0b0d15025d5bd0984a5dfd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/n8nc/releases/download/v0.6.0/n8nc-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a17a071cff19d60caac79a953ab7a23dc0403c58a0c0d33ef08a5a35a741da3"
    else
      url "https://github.com/rvben/n8nc/releases/download/v0.6.0/n8nc-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59126590de795a44142fdb39bbf2f7b51a3d98305e365ab6db9a19b5b4aba061"
    end
  end

  def install
    bin.install "n8nc"
  end

  test do
    system "#{bin}/n8nc", "--version"
  end
end
