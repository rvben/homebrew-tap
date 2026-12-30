class ZoomCli < Formula
  desc "CLI for Zoom"
  homepage "https://github.com/rvben/zoom-cli"
  version "0.2.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.12/zoom-cli-v0.2.12-aarch64-apple-darwin.tar.gz"
      sha256 "6164d84e3d07b41b99ab6117c30474c7eba6792998df3bc5a98fcf4449ce8e8f"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.12/zoom-cli-v0.2.12-x86_64-apple-darwin.tar.gz"
      sha256 "bf5763a386489d70c0b949a464d08b3059400fc34c173743d9fec72a3070e840"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.12/zoom-cli-v0.2.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e47dae2ee6b3ac53fbb07c61c8dfe641a3a8ed18f91281e4339bace0d90cfd72"
    else
      url "https://github.com/rvben/zoom-cli/releases/download/v0.2.12/zoom-cli-v0.2.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59585551eec36458adc0481806e8026b63ed064ec5710a98800f7d9691e7307a"
    end
  end

  def install
    bin.install "zoom"
  end

  test do
    system "#{bin}/zoom", "--version"
  end
end
