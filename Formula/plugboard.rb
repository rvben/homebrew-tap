class Plugboard < Formula
  desc "Unofficial web dashboard and admin for Tasmota and Shelly smart devices"
  homepage "https://github.com/rvben/plugboard"
  version "0.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/plugboard/releases/download/v0.2.4/plugboard-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "f7403e75d8fdc5d862fb528fe4273cd75d42f5da01d74983d070d0000229ed19"
    else
      url "https://github.com/rvben/plugboard/releases/download/v0.2.4/plugboard-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "12ecefac685ff649445a1608b84917118c7b8e9a9336db95d4b20341da0f40d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/plugboard/releases/download/v0.2.4/plugboard-v0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "586c3d0ebd938100d1501eba31b5a0f91df5e70535edd96a6c61c5c31a53dfc8"
    else
      url "https://github.com/rvben/plugboard/releases/download/v0.2.4/plugboard-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c9639289f79e392dd3534dfae500e565f660a00363e9130d764b1c14a82ea6d"
    end
  end

  def install
    bin.install "plugboard"
  end

  test do
    system "#{bin}/plugboard", "--version"
  end
end
