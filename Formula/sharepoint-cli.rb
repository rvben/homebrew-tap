class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.9/sharepoint-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "2f7f91ad977b69a0ae109edfd9870da234c03144f110e737ca799968c0b8b2a9"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.9/sharepoint-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "c2e3952f5b853b82425e01817bfbab8ddfaf16e0f7ea3a10c1c29c71ffb7b90b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.9/sharepoint-v0.1.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29e1e2709b56a45f9490b80ef66e8b21c66ad2cd07285de2c1d5f9a993af8c51"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.9/sharepoint-v0.1.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6559cb126b2ad4c66fe307ca47f79ddf7b7b68b2aba2291a8002a51dec01482"
    end
  end

  def install
    bin.install "sharepoint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharepoint --version")
    assert_match "Usage:", shell_output("#{bin}/sharepoint --help")
  end
end
