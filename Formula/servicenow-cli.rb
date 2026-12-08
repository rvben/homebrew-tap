class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.7/servicenow-cli-v0.6.7-aarch64-apple-darwin.tar.gz"
      sha256 "ccf42bdf0a294fd5994a3add1a2471d4aeda44a82f3c33ab0d142e0884e37923"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.7/servicenow-cli-v0.6.7-x86_64-apple-darwin.tar.gz"
      sha256 "414d33f73f27d65ab2269ae69e49f4e871325f39e498caad1a8a2a7abd8c7e0c"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.7.crate"
      sha256 "6d78599383072b31fd20d9ee925b97e33931beff40e8b1d31dce0a87fed1293b"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.7.crate"
      sha256 "6d78599383072b31fd20d9ee925b97e33931beff40e8b1d31dce0a87fed1293b"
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
