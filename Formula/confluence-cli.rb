class ConfluenceCli < Formula
  desc "A CLI for reading, searching, syncing, and automating Confluence"
  homepage "https://github.com/rvben/confluence-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.43/confluence-cli-v0.1.43-aarch64-apple-darwin.tar.gz"
      sha256 "eec52515e032eb2241e243308469e64deb82f0925fb2eb00bcb2595bbe1800bb"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.43/confluence-cli-v0.1.43-x86_64-apple-darwin.tar.gz"
      sha256 "ca36b63723dbb757ec490d43909461c859d588b0d922d217fc441098068709ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.43/confluence-cli-v0.1.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e64c890c9b8263a7ca2b577b869a1a035e6c6278b157b1427f4583a55a771f94"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.43/confluence-cli-v0.1.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "563a2194857de8d5027784a002df86ca1ee47a8adfdfb368b27b063550820f14"
    end
  end

  def install
    bin.install "confluence"
  end

  test do
    assert_match version, shell_output("#{bin}/confluence --version")
  end
end
