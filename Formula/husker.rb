class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.4.61"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.61/husker-v0.4.61-aarch64-apple-darwin.tar.gz"
      sha256 "ad8f8edb1ae6613fd25c0def03b5d3c28b8dd27ffbbf483012a4df9ac3a98250"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.61/husker-v0.4.61-x86_64-apple-darwin.tar.gz"
      sha256 "6e05ac4644b81e13f9d8448591dcd5fac4b149b525d278e20f07e81a781bc575"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.4.61/husker-v0.4.61-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0f6dc1eaf0c4114b446ff239a0beb81b44847e1be5cb77be524419b50170776"
    else
      url "https://github.com/rvben/husker/releases/download/v0.4.61/husker-v0.4.61-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0715b6dd01588fad30fd45b367f9090f265e63db83965865f4dda1665b9ba6f7"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
