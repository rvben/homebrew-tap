class Clispec < Formula
  desc "Score CLI tools against The CLI Spec"
  homepage "https://github.com/rvben/clispec-cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.1/clispec-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "53abffbcc65a30a128a41b11f3cd6fec1ba835b746999940c41e601057bf0af2"
    else
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.1/clispec-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "3dded9fcc4c20d3dff722ad0ab4a51a37ea3f2e69516f84c6aa36991c7a3bc50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.1/clispec-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93c681db83bb6fd0a56f64971ff41821875625f69c82af5479d0c2112a950f54"
    else
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.1/clispec-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "780664e40368ee4e78628a686e4b4f2d7f31de370656e2c8fce43fd07deb232a"
    end
  end

  def install
    bin.install "clispec"
  end

  test do
    system "#{bin}/clispec", "--version"
  end
end
