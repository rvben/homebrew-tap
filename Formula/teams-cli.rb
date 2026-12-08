class TeamsCli < Formula
  desc "Manage Microsoft Teams from the terminal"
  homepage "https://github.com/rvben/teams-cli"
  version "0.2.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.10/teams-cli-v0.2.10-aarch64-apple-darwin.tar.gz"
      sha256 "5378f40a384bbbf7d72f059589a5d6b576417960d109afa6da59490083c2de8a"
    else
      url "https://github.com/rvben/teams-cli/releases/download/v0.2.10/teams-cli-v0.2.10-x86_64-apple-darwin.tar.gz"
      sha256 "99569c2c12f48aed270f8833f1fb063531b4802c53c2056948d2fc249092e56b"
    end
  end

  on_linux do
    depends_on "perl" => :build
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.10.crate"
      sha256 "19217c8f21a41417db43e62be73367db39be662cf67952c890e2e4c602874760"
    end
    on_intel do
      url "https://static.crates.io/crates/teams-cli/teams-cli-0.2.10.crate"
      sha256 "19217c8f21a41417db43e62be73367db39be662cf67952c890e2e4c602874760"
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
