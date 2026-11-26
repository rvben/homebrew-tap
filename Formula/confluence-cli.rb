class ConfluenceCli < Formula
  desc "A CLI for reading, searching, syncing, and automating Confluence"
  homepage "https://github.com/rvben/confluence-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.46/confluence-cli-v0.1.46-aarch64-apple-darwin.tar.gz"
      sha256 "5fb28bbd9e31b74987b247596431706ec86eb41d08101034eb5a076c7e1d20b0"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.46/confluence-cli-v0.1.46-x86_64-apple-darwin.tar.gz"
      sha256 "3e81028b194983de53a03ba6ca10d2fdd06caf243164d3c6317297a4581fbbfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.46/confluence-cli-v0.1.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6bfc1b45c71c67c2bedbf69974567471af93b39ca32eaa5d66a55ecac780a976"
    end

    on_intel do
      url "https://github.com/rvben/confluence-cli/releases/download/v0.1.46/confluence-cli-v0.1.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "233e0936e854d618ecb52380062e192de0d61723f8ef833b1372d7992e686c51"
    end
  end

  def install
    bin.install "confluence"
  end

  test do
    assert_match version, shell_output("#{bin}/confluence --version")
  end
end
