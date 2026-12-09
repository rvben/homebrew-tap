class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.10/servicenow-cli-v0.6.10-aarch64-apple-darwin.tar.gz"
      sha256 "7cdcca4175028be9e64c89f9494acd6515d2e51b444f8e260d30a798f23f6a5d"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.10/servicenow-cli-v0.6.10-x86_64-apple-darwin.tar.gz"
      sha256 "5a989f3d0c9853403f459dd6e579fc90fb2b7a9b4455015ed3f503a1248f1073"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.10.crate"
      sha256 "181aa363b67fcb008ffb37f05e1bcadf8a8ad5305ce7be199a44b19cd1607532"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.10.crate"
      sha256 "181aa363b67fcb008ffb37f05e1bcadf8a8ad5305ce7be199a44b19cd1607532"
    end
  end

  def install
    if OS.linux?
      system "cargo", "install", *std_cargo_args, "--bin", "servicenow"
    else
      bin.install "servicenow"
    end
    bin.install_symlink "servicenow" => "servicenow-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/servicenow --version")
    assert_match version.to_s, shell_output("#{bin}/servicenow-cli --version")
    assert_match "Usage:", shell_output("#{bin}/servicenow --help")
  end
end
