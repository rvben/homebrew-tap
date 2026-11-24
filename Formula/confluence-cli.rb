class ConfluenceCli < Formula
  desc "A CLI for reading, searching, syncing, and automating Confluence"
  homepage "https://github.com/rvben/confluence-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.44/confluence-cli-v0.1.44-aarch64-apple-darwin.tar.gz"
      sha256 "2a6e4b70ec091fe9d470518591d7e0be2c647770476f1f704a450958de517506"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.44/confluence-cli-v0.1.44-x86_64-apple-darwin.tar.gz"
      sha256 "958988b3581114261af22722c170c7692bfdf1cc96b7ee6ffa907766478279ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.44/confluence-cli-v0.1.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99ad0a15c4c892ee62c59bcd9a2ce2adce5c58f2e6bb567ab386c759aaff09a1"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.44/confluence-cli-v0.1.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb350212aa017b10228a77404d1f467c78554c300fb90bec4a3700cc5c89b1ea"
    end
  end

  def install
    bin.install "confluence"
  end

  test do
    assert_match version, shell_output("#{bin}/confluence --version")
  end
end
