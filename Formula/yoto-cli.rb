class YotoCli < Formula
  desc "Manage Yoto Make Your Own playlists from the command-line"
  homepage "https://github.com/rvben/yoto-cli"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.1/yoto-cli-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "cfe1156f4fa26ddef529b7972af98c386b7508e7e18aed44c74303331382b143"
    else
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.1/yoto-cli-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "f746502746e301a6273fadc59bff28a079cf071c5f3da42092e08f2a52defd58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.1/yoto-cli-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f532be40e5e8f17bfabda2d06768ce3678c61900214f74bf2ffd4f0946d8c607"
    else
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.1/yoto-cli-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "594f5ac2b281678b15b91b62692e1d3f0709bd9cae7ad6340be7d707de4925ec"
    end
  end

  def install
    bin.install "yoto-cli"
  end

  test do
    system "#{bin}/yoto-cli", "--version"
  end
end
