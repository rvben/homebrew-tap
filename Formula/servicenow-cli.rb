class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.6/servicenow-cli-v0.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "0e855983e2218b60d54e582334014bd0e5d63fdfce314f9870960c6d334c87d1"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.6/servicenow-cli-v0.6.6-x86_64-apple-darwin.tar.gz"
      sha256 "f9b5010ab84a2f1db3f7e1957bb794417d7b114e374f32f555180f32e3e9060e"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.6.crate"
      sha256 "da182a8eeee4c26020b695647a02711ed3251a86359e5eabbec5fc6165cd84e4"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.6.crate"
      sha256 "da182a8eeee4c26020b695647a02711ed3251a86359e5eabbec5fc6165cd84e4"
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
