class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.10/sharepoint-v0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "aae2c0e0eeee877884c164775d8a26be0215b4fe97c77fd614eebe206ceea910"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.10/sharepoint-v0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "7a7c939a1df4d16200f17a3321224a226529091e6aa251bb8943c4d13a65ae43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.10/sharepoint-v0.1.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fb6334976a50e2ca6cde47469f88cfba8ff7904939bfa2dbf29b7c8b9e859d3"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.10/sharepoint-v0.1.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7228cde85788dae2561dcc6fd9f7da11e130247cf9bc233cdf69940ca4966599"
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
