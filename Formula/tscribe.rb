class Tscribe < Formula
  desc "Transcribe any video/audio URL into agent-friendly markdown using whisper.cpp"
  homepage "https://github.com/rvben/tscribe"
  version "0.3.0"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/tscribe/releases/download/v0.3.0/tscribe-aarch64-apple-darwin.tar.gz"
      sha256 "07e583fdffafb1d6d2a077fef9e37b9172c6a77e4bfc33cb8ff9276d42e3dc44"
    else
      url "https://github.com/rvben/tscribe/releases/download/v0.3.0/tscribe-x86_64-apple-darwin.tar.gz"
      sha256 "893cbb7c298f009967c8b9144dde72ac93ef4803f377a03ae1317098784805cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/tscribe/releases/download/v0.3.0/tscribe-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fd9b00a375fc343ddd74cd024ff61ad117049417e7e9cdecc751d662559d26f"
    else
      url "https://github.com/rvben/tscribe/releases/download/v0.3.0/tscribe-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d48ccafd5d8386db875bd1ac3e0bc2f06b5107c075750dcb81ab25821456f903"
    end
  end

  def install
    bin.install "tscribe"
  end

  test do
    system "#{bin}/tscribe", "--version"
  end
end
