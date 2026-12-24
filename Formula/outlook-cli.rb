class OutlookCli < Formula
  desc "Read and manage Outlook mail and calendars"
  homepage "https://github.com/rvben/outlook-cli"
  version "0.2.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.8/outlook-v0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "f807758127018906e6d9688b4affab80e5b9815a424f02204cc71e500e490327"
    else
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.8/outlook-v0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "c3585285da2dd3b59b9509d52948821e2e46db970cd4b0c84c9d83b452dc38e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.8/outlook-v0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9fde85b54485c22ab6605a78d67392c1f85fceb2ad924f4f58b821a9ed11bc49"
    else
      url "https://github.com/rvben/outlook-cli/releases/download/v0.2.8/outlook-v0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7425edaa56821521958fe305102d2b5d57ae16d14aac756dcf496a80514fce21"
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
