class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.10/husker-v0.5.10-aarch64-apple-darwin.tar.gz"
      sha256 "3c84eee33762aedbdfadeebf5d31b9c3c9217e33b6566fa19dcf3eb510247b40"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.10/husker-v0.5.10-x86_64-apple-darwin.tar.gz"
      sha256 "a85a1e36d8c268109ac4443d3519872d7da8390f36de448cee56dcf8e016f6d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.10/husker-v0.5.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e3653aefcf11e242a20efea0cbc8469daa639074d8971bbfa2e6639c60650a8"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.10/husker-v0.5.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1db9a0128c3412f235854795571ff2ec07e3af3452feb81771fb96fbb03b0de2"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
