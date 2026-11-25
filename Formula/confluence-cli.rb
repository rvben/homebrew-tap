class ConfluenceCli < Formula
  desc "A CLI for reading, searching, syncing, and automating Confluence"
  homepage "https://github.com/rvben/confluence-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.45/confluence-cli-v0.1.45-aarch64-apple-darwin.tar.gz"
      sha256 "1e163279343a60f76df04e711b173d92a9638f01b1be1affa40d8bc79c1e4075"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.45/confluence-cli-v0.1.45-x86_64-apple-darwin.tar.gz"
      sha256 "d8cc9c81a1d5d6de21fe899d1519f1409cce4910e68c7d91f8b3bb14d83f58cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.45/confluence-cli-v0.1.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b32d04fd004130717cf232cf1574826c8adeb4a6418527e6f156add4916ec6b"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.45/confluence-cli-v0.1.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28412f578c5c479880bc4b4fddc76e2dbfe636598b55301fd031f9686fac3c72"
    end
  end

  def install
    bin.install "confluence"
  end

  test do
    assert_match version, shell_output("#{bin}/confluence --version")
  end
end
