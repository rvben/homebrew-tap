class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.1/husker-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "2a972029404c53a341c6d4008aef1c247a1bb6276cfe5750df58125cf48faa45"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.1/husker-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "b5b97f23b2ce434c5816938f43dd0a5d9c3162c53d08bd61fe1f081e7c069d56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.1/husker-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6292900f6e8f69db84a8f21e69ed9db83e45c9fe785e97bed2b5fcaa63e7d86a"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.1/husker-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "817e9b25e3af9d024d8edfc13baeae31600948485311da919477500349a67a47"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
