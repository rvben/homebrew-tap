class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.36/vership-v0.5.36-aarch64-apple-darwin.tar.gz"
      sha256 "e3cd78618e7b4513a66108e142013f64854e212d3849494e653eb73b11a32330"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.36/vership-v0.5.36-x86_64-apple-darwin.tar.gz"
      sha256 "b809f89984cf883dcc1ef4a15f2d90f9e19120e444f03fa3b878d5f0c990356b"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.36.crate"
      sha256 "ad65fb686d7ecb4e6f048e12e2ee634036080d18da036ad9b6a9b91a2ea9fbb7"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.36.crate"
      sha256 "ad65fb686d7ecb4e6f048e12e2ee634036080d18da036ad9b6a9b91a2ea9fbb7"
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
