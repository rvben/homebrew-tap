class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.4/servicenow-cli-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "bf17b255b79d7f7d15037f4d1218cd9ee1fb42f80aee8049859ade2066f84b13"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.4/servicenow-cli-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "774037861fb8e714517a6a8dcdbd6e65a75e9718ec5095d11bbd2acf18c84506"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.4.crate"
      sha256 "d22883d6da6a280e7a14f76f27de306b4637595872b89a10769ef300d225aa24"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.4.crate"
      sha256 "d22883d6da6a280e7a14f76f27de306b4637595872b89a10769ef300d225aa24"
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
