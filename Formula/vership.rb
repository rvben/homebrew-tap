class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.39/vership-v0.5.39-aarch64-apple-darwin.tar.gz"
      sha256 "4eeeefe87ee1c4b26305db425a38031cebab25f9d1755a03655b4fd14e024abb"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.39/vership-v0.5.39-x86_64-apple-darwin.tar.gz"
      sha256 "a97648e563f1754cbab59eca0437273c8504884dfde8dc06450c6c016ac236c7"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.39.crate"
      sha256 "d65d18ed8612d12ccec5b90c31e5e8d3e05d0ab7379d8560629b3726b1bd3124"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.39.crate"
      sha256 "d65d18ed8612d12ccec5b90c31e5e8d3e05d0ab7379d8560629b3726b1bd3124"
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
