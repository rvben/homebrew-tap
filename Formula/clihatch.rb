class Clihatch < Formula
  desc "Scaffold a clispec-compliant, agent-facing Rust CLI in seconds"
  homepage "https://github.com/rvben/clihatch"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clihatch/releases/download/v0.1.7/clihatch-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "e8ff5016bd4c18cb43062d3d40d9bcdcf3e1dd5f5123b90fa6b591dc2988ee1d"
    else
      url "https://github.com/rvben/clihatch/releases/download/v0.1.7/clihatch-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "fbc4395973bb1c74ef345f464de5dacdbc7fc7f5664406c5731279a0cad3e08a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clihatch/releases/download/v0.1.7/clihatch-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c71bbf83f013b97161a4c51e17f32ec054e0b3659240b46fb337fab2d3c188bb"
    else
      url "https://github.com/rvben/clihatch/releases/download/v0.1.7/clihatch-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6645fcce8a4624686cd35919e0695f3ab54eb5ebeef43c90fd12b1096cfbc6f2"
    end
  end

  def install
    bin.install "clihatch"
  end

  test do
    system "#{bin}/clihatch", "--version"
  end
end
