class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.35/vership-v0.5.35-aarch64-apple-darwin.tar.gz"
      sha256 "f4babd3f2a439cdc3189a0849edd8937fea2d93d0f1783b23dc2f8bdf777f420"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.35/vership-v0.5.35-x86_64-apple-darwin.tar.gz"
      sha256 "db9beb896964ff4fc7d3ae9f9d179b60f08088a824de62efbd128d9f9af3bd26"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.35.crate"
      sha256 "216671e087a44844e2ee97c65adced033af8bc1fdee03f6e39eea3faf8957fad"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.35.crate"
      sha256 "216671e087a44844e2ee97c65adced033af8bc1fdee03f6e39eea3faf8957fad"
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
