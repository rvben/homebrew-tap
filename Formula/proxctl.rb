class Proxctl < Formula
  desc "CLI for Proxmox VE"
  homepage "https://github.com/rvben/proxctl"
  version "0.2.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/proxctl/releases/download/v0.2.13/proxctl-v0.2.13-aarch64-apple-darwin.tar.gz"
      sha256 "ab1eaba32abcf761117a33ac91c46a82a38cd5f88f69f67c2a7cc30c72922328"
    else
      url "https://github.com/rvben/proxctl/releases/download/v0.2.13/proxctl-v0.2.13-x86_64-apple-darwin.tar.gz"
      sha256 "8702917f2bf0b71d1a09c5b4ad86b9d8160e981a6e4ee04a9ad80a71435812dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/proxctl/releases/download/v0.2.13/proxctl-v0.2.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6afd0e14da317be751b971851eb0c95e57dd4d4c7666594476c67d6db4c0321d"
    else
      url "https://github.com/rvben/proxctl/releases/download/v0.2.13/proxctl-v0.2.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b62093ee5a53b1b6680234e8f91123376d59199cdc3992c60ee249d266db8ae"
    end
  end

  def install
    bin.install "proxctl"
  end

  test do
    system "#{bin}/proxctl", "--version"
  end
end
