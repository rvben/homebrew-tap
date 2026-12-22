class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.8/husker-v0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "ce85924f359abd0856ffc2d9c6374049004e6a2bd6154c2ae63792789962ec12"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.8/husker-v0.5.8-x86_64-apple-darwin.tar.gz"
      sha256 "805903935d239f010c2e0e19b9e001063720be541869871d33f18d312a9c1dc4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.8/husker-v0.5.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac9d15c7e7345ad71da57f5ff7fb81d8018067e663a55d32b81fc40596181c6e"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.8/husker-v0.5.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a58ea6a45884bfedeeaa2e5c357d70b6b28fb0ed4ebd8fb4849a8c83f1edfe23"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
