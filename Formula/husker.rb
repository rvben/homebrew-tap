class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.0/husker-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "487a1b30d3818b5c030ef65c9a7e2f4329efa52ed627900b8cf430a6e0f16fe6"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.0/husker-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "d3bb2f516a9c256f8c5ce4c9e99b3bec2f4fef0a2e09ed660dbcb137d580f26b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.0/husker-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57dbf75e1dee8a766832fee6605da5d1c8698a4ba95a4815b1bbf257481dac76"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.0/husker-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ab353e8cdadaca62bf7ba592e2c6285cfdf8b999d7665d24eb8c8de3d660357"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
