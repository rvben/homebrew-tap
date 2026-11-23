class ConfluenceCli < Formula
  desc "A CLI for reading, searching, syncing, and automating Confluence"
  homepage "https://github.com/rvben/confluence-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.42/confluence-cli-v0.1.42-aarch64-apple-darwin.tar.gz"
      sha256 "b829447f5c7748c74f8207ace3014ce6a9f053fc24febb2f4a57b0b7425e7d36"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.42/confluence-cli-v0.1.42-x86_64-apple-darwin.tar.gz"
      sha256 "02d43daabe6cba4367fe5395f20ead6311ab5ead9d6ae39ec6fa4902f7cb2e21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.42/confluence-cli-v0.1.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3396d6eec63d0fc8f88384f498094185bc553ea3a1f7270233e6d737b1113324"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.42/confluence-cli-v0.1.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0526773278cccc2e72c5dd113aba7bcb21b39fa201a196f722481b28842e3b5"
    end
  end

  def install
    bin.install "confluence"
  end

  test do
    assert_match version, shell_output("#{bin}/confluence --version")
  end
end
