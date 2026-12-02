class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.6/sharepoint-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "f65cc89d783b70feeb42a635420be883be0ab89cc0dec09c2d61340cb0a13ab0"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.6/sharepoint-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "26abda33d0d157826a60227976418e5ddcce8cf179b52d12e0d986b10b5497e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.6/sharepoint-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "380a2c2e9dd50c84c20c0dc903bd7ce7bea56fe04c23583c6edfd387999f772d"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.6/sharepoint-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a234931d0f6fe56cc47558a1e4a930e124ed7d65f67549c9cc2435ca2e7023b7"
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
