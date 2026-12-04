class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.8/sharepoint-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "47940837a1be2e443394779382369b741a3010909b653563c2e9b457cddb5580"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.8/sharepoint-v0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "a24d356ae1f22b826fcf254e0e37581e62e7ad89993b2bb51ca947b9bbe1d5de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.8/sharepoint-v0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ba02ef564763702daa5bbc944a61a9862b53809b25d9f39dd53bb53bedfc48c"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.8/sharepoint-v0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "126d13adba3ecb8bfef9567b2c08b8d78c416fdfc5fe53c15db8c26b12e32d48"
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
