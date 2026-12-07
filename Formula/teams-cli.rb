class TeamsCli < Formula
  desc "Manage Microsoft Teams from the terminal"
  homepage "https://github.com/rvben/teams-cli"
  version "0.2.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.8/teams-cli-v0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "8d0f8d38e3fa78b0511e9eba42d45d99cc73203d35ce25db9a244e8f4697efce"
    else
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.8/teams-cli-v0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "66acae217d9683ace9c85469044e286e37e39c4de50a0f0a18d6bd5153462c7b"
    end
  end

  on_linux do
    depends_on "perl" => :build
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.8.crate"
      sha256 "4f4945acd046f98203aff39225c41297aea08865aafa06e6f63c4a450ffa402a"
    end
    on_intel do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.8.crate"
      sha256 "4f4945acd046f98203aff39225c41297aea08865aafa06e6f63c4a450ffa402a"
    end
  end

  def install
    if OS.linux?
      system "cargo", "install", *std_cargo_args, "--bin", "teams"
    else
      bin.install "teams"
    end
    bin.install_symlink "teams" => "teams-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teams --version")
    assert_match version.to_s, shell_output("#{bin}/teams-cli --version")
    assert_match "Usage:", shell_output("#{bin}/teams --help")
  end
end
