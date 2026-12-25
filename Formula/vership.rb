class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.38"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.38/vership-v0.5.38-aarch64-apple-darwin.tar.gz"
      sha256 "9e4d87d508d2538d94c7bd9c2e41bdb3e924aaebe397546aa74a0b772a285361"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.38/vership-v0.5.38-x86_64-apple-darwin.tar.gz"
      sha256 "6de05613fa1003c3945c6d8c8a0abc2aeb944b721c117075cfe566ef55fa1c10"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.38.crate"
      sha256 "5d7f1ea6addc2e2fb0fdc2a2079ec62f77c1fe5b17b6332c991c5d85a6b5e516"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.38.crate"
      sha256 "5d7f1ea6addc2e2fb0fdc2a2079ec62f77c1fe5b17b6332c991c5d85a6b5e516"
    end
  end

  def install
    if OS.linux?
      system "cargo", "install", *std_cargo_args, "--bin", "vership"
    else
      bin.install "vership"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vership --version")
    assert_match "Usage:", shell_output("#{bin}/vership --help")
    assert_equal "vership", JSON.parse(shell_output("#{bin}/vership schema")).fetch("name")
  end
end
