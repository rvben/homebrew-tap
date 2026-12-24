class OutlookCli < Formula
  desc "Read and manage Outlook mail and calendars"
  homepage "https://github.com/rvben/outlook-cli"
  version "0.2.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.7/outlook-v0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "42ac70e4ead5698c8051d2dde585207c9a38af401641c5bf769a5415888a9065"
    else
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.7/outlook-v0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "e7778f3980d625197355f07f5e7a72a488650bbd4b965b8460140573f48071bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.7/outlook-v0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f9fba48692a21acdd86c51b091b89d594003152334ce5358bb96dec0e9fb96c"
    else
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.7/outlook-v0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6309c568012dd7cc4197b0e45a459cdf345af980ee764876a99fe187f030ad3"
    end
  end

  def install
    bin.install "outlook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outlook --version")
    assert_match "Usage:", shell_output("#{bin}/outlook --help")
  end
end
