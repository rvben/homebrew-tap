class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.8/servicenow-cli-v0.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "dc9fdff827d7b607f59b73ee7022b60d51d45373532683aff9bd0382b0984f62"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.8/servicenow-cli-v0.6.8-x86_64-apple-darwin.tar.gz"
      sha256 "c3231a53117221127e19f33c01f5c63df56a19203e1b2f30475ed454516b3460"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.8.crate"
      sha256 "70f845938fe82fe01580971c74fab178f24f7d1796bf8554baf9a24844da03fd"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.8.crate"
      sha256 "70f845938fe82fe01580971c74fab178f24f7d1796bf8554baf9a24844da03fd"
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
