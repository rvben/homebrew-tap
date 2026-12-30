class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.19.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.1/upd-v0.19.1-aarch64-apple-darwin.tar.gz"
      sha256 "f3aeefdd2c58638d47a2b4bce9ebd1ecfb224ce91d1014ae396dd080c4b6d1ee"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.1/upd-v0.19.1-x86_64-apple-darwin.tar.gz"
      sha256 "99d1a3e603b61f1b42bdbe244fd2521c9155129c01ee38df9dbad8850cd4ff69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.1/upd-v0.19.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "432a717e198e409c3537d8511b9aef631737f4ac30fd9b3c4e00c8ad4c8d3f7a"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.1/upd-v0.19.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94f7e9ad56f401b6d44311f0bbef0ccc5a3b42c4c3b5d2b7e2be9037cbe624bf"
    end
  end

  def install
    bin.install "upd"
    bin.install_symlink "upd" => "upd-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/upd --version")
    assert_match version.to_s, shell_output("#{bin}/upd-cli --version")
    assert_match "Usage:", shell_output("#{bin}/upd --help")
  end
end
