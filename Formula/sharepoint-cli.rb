class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.3/sharepoint-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "33e2a86afd31fc6e6b867faf2b50162e4b10cc0d74d27996c8e96d1b53964b0f"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.3/sharepoint-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "57668eefbc1cb8b7f257e1d51464924f9b63c687c86a0d6e3ed77832da901be3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.3/sharepoint-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e80bb9931ddb47efe6f663d2edf0e88173ba43fcef8fd005a2b5152ad535cc0a"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.3/sharepoint-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23177013648d4853234e932394ea363dcbf5932653d32e7045372cead79b6869"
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
