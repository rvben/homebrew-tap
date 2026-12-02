class Vership < Formula
  desc "Multi-target release orchestrator"
  homepage "https://github.com/rvben/vership"
  version "0.5.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/vership/releases/download/v0.5.33/vership-v0.5.33-aarch64-apple-darwin.tar.gz"
      sha256 "bdff7d36d7753f0cef0175cae8bc093ec5d522d51326ca10f436c8ce29150b57"
    else
      url "https://github.com/rvben/vership/releases/download/v0.5.33/vership-v0.5.33-x86_64-apple-darwin.tar.gz"
      sha256 "ffa7f711c94158862cff2d6e6c26ccf4382019017c4f79469667a65010023ac5"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/vership/vership-0.5.33.crate"
      sha256 "73eea93e50780fce159938b2cb6fe795d6df415f3ef0b662ff5b08ac482400f6"
    end
    on_intel do
      url "https://static.crates.io/crates/vership/vership-0.5.33.crate"
      sha256 "73eea93e50780fce159938b2cb6fe795d6df415f3ef0b662ff5b08ac482400f6"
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
