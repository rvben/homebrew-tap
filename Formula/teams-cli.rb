class TeamsCli < Formula
  desc "Manage Microsoft Teams from the terminal"
  homepage "https://github.com/rvben/teams-cli"
  version "0.2.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.11/teams-cli-v0.2.11-aarch64-apple-darwin.tar.gz"
      sha256 "11034344b949f963f1c97d742b044406bffba5597f7ccf7774bc0f40a561b364"
    else
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.11/teams-cli-v0.2.11-x86_64-apple-darwin.tar.gz"
      sha256 "aaeb7491f26fa05f89d9ccf8bbdfbd69b6e3432ca65404ec050c567ab8ecab26"
    end
  end

  on_linux do
    depends_on "perl" => :build
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.11.crate"
      sha256 "cbda342efd971768481f8142efd5b6d4511ee06f246f53717f7c2d16df0f35a3"
    end
    on_intel do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.11.crate"
      sha256 "cbda342efd971768481f8142efd5b6d4511ee06f246f53717f7c2d16df0f35a3"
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
