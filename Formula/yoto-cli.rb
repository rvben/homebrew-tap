class YotoCli < Formula
  desc "Manage Yoto Make Your Own playlists from the command-line"
  homepage "https://github.com/rvben/yoto-cli"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.2/yoto-cli-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "d0de3d65cfdf27ebe61e8bd6eb6a1fa2b1c2ab544a82c961ea9fd36a0ac1448e"
    else
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.2/yoto-cli-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "a65358e83f2c098b4f9fff4ea419fcebce28b740d60aeced30d36ffcb598a613"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.2/yoto-cli-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "227725d17e95cc5a3bdbba7c3d1716bcbb9704671b692f8c37a43be7a49bfe69"
    else
      url "https://github.com/rvben/yoto-cli/releases/download/v0.2.2/yoto-cli-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "919a26377ec341fff885d5465451bc728cb49b428f684b82fa9aa525f6da25c2"
    end
  end

  def install
    bin.install "yoto-cli"
  end

  test do
    system "#{bin}/yoto-cli", "--version"
  end
end
