class ServicenowCli < Formula
  desc "Manage ServiceNow records and workflows"
  homepage "https://github.com/rvben/servicenow-cli"
  version "0.6.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.5/servicenow-cli-v0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "2244628a99e49343dee478fc3d0e3b6b698b61b1ddaecd1387e39ddc15be48cc"
    else
      url "https://github.com/rvben/servicenow-cli/releases/download/v0.6.5/servicenow-cli-v0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "643a2c97e22b869b635c4b8bbd21a4ebe4375fc68952a153eccfb5bebb8a935e"
    end
  end

  on_linux do
    depends_on "rust" => :build

    on_arm do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.5.crate"
      sha256 "c94a270db38a4b4f875d4855be6a4dd880a012c7b924255db445332823692ed1"
    end
    on_intel do
      url "https://static.crates.io/crates/servicenow-cli/servicenow-cli-0.6.5.crate"
      sha256 "c94a270db38a4b4f875d4855be6a4dd880a012c7b924255db445332823692ed1"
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
