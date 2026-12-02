class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.34/vership-v0.5.34-aarch64-apple-darwin.tar.gz"
      sha256 "f685c5e99cd4d4a1075579f10115e4ed30add9473e377efd67713703cbb5fbc5"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.34/vership-v0.5.34-x86_64-apple-darwin.tar.gz"
      sha256 "d91577d956b7a1a091c3be631c51dcda111e66bfca4f4e4d2a9618f95818f3c1"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.34.crate"
      sha256 "78d60d42c73ae9ded1dddf5140f4daf641498794d5cdc2c4c2dc7d75b7546605"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.34.crate"
      sha256 "78d60d42c73ae9ded1dddf5140f4daf641498794d5cdc2c4c2dc7d75b7546605"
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
