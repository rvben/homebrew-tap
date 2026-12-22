class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.37/vership-v0.5.37-aarch64-apple-darwin.tar.gz"
      sha256 "e2a766d835d6d9b387d1302f6ad475b83b8f1a288bf7754f2a64415df3fe5bc1"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.37/vership-v0.5.37-x86_64-apple-darwin.tar.gz"
      sha256 "0d97e6173a86b8c38f834972d34da60f4f2fc4430555ba500926217624549f22"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.37.crate"
      sha256 "c6223e823ed272c73c58fa648557a86daeba5be08f388b7474f0710b1ac30e79"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.37.crate"
      sha256 "c6223e823ed272c73c58fa648557a86daeba5be08f388b7474f0710b1ac30e79"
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
