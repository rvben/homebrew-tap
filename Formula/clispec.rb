class Clispec < Formula
  desc "Score CLI tools against The CLI Spec"
  homepage "https://github.com/rvben/clispec-cli"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.2/clispec-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "c982f3828fdc6f407f780e55f5504d61d42ba8c76150485b098533121e2045df"
    else
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.2/clispec-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "7dd0590a74aa3e0a0c3f260c456c197dd29ec65cb752d9dfbeddabebabe82391"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.2/clispec-v0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f11407965861a226f7c4a2518b2900c2f1bbfb85816f43f0b8ba1ce1ade5d29"
    else
      url "https://github.com/rvben/clispec-cli/releases/download/v0.3.2/clispec-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99b8bd4c805b47c315f2c750680b04b6b2733263bd4fc892b8c4759a58e748f7"
    end
  end

  def install
    bin.install "clispec"
  end

  test do
    system "#{bin}/clispec", "--version"
  end
end
