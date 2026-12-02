class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.5/sharepoint-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "d435202b29cf8534dfe2f71aa58eaa2b93cf8eeef6fe37cef589dc583051b462"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.5/sharepoint-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "db7da29473f55dd57bb6ce504795fb5d909072b41b71c866f46cae707dcb25b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.5/sharepoint-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5bda2369f34f7a294eb15727d0f8c00eb0c88def88b8e1329ad9274f911b9278"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.5/sharepoint-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aabb113124fea91cf7617965d6af077ddc85a597e9cd707b65815f6c5e2118ff"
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
