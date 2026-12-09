class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.9/servicenow-cli-v0.6.9-aarch64-apple-darwin.tar.gz"
      sha256 "9abd13b08188657f9e69635bb45f8352790a14298827f978c5ff6d5387d89255"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.9/servicenow-cli-v0.6.9-x86_64-apple-darwin.tar.gz"
      sha256 "7b7579c8447ba328c6d033e3fd43928b614689ca7effb9fcee93ec58fd9d944f"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.9.crate"
      sha256 "bc546002f4b14b6879aba8b03c2b6f7e2a8ad24a42be611e2c1fe7890c1af110"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.9.crate"
      sha256 "bc546002f4b14b6879aba8b03c2b6f7e2a8ad24a42be611e2c1fe7890c1af110"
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
