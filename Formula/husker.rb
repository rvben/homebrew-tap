class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.9/husker-v0.5.9-aarch64-apple-darwin.tar.gz"
      sha256 "a1bfad262253160391997f297f6f755370511cf98e18d6124f3cc9a843a68dc9"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.9/husker-v0.5.9-x86_64-apple-darwin.tar.gz"
      sha256 "f09143bbc04cdc85c30703dd7f097e665c58a25721ff672de656323f2cd29802"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.9/husker-v0.5.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a70d91a6f6ea82d4ea46323fb0caebc34d1f037c332e94465f217af82cd96f6e"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.9/husker-v0.5.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc54f060b124ca22a0f75aad1eb84264f8b319b447812f63081e19b648302153"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
