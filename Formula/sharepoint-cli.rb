class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.7/sharepoint-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "7cecde469b7dcfd3fdad3ee33747d952a3f4e29d1793e6df88c87d0a61f607b8"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.7/sharepoint-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "da13db4b94983987fc8bd2923bd80e28901488226481b14f01cb8102ce36e92b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.7/sharepoint-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23470ca39aab54fe3badcaee19a927e5f09bf3be13519a68d16341a64729c3cf"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.7/sharepoint-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "263e3ec0873c636453df1b2bfc21f5f3ec4d9b4cc2332d61f697ac767a30a41d"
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
