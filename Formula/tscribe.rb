class Tscribe < Formula
  desc "Transcribe any video/audio URL into agent-friendly markdown using whisper.cpp"
  homepage "https://github.com/rvben/tscribe"
  version "0.3.1"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/tscribe/releases/download/v0.3.1/tscribe-aarch64-apple-darwin.tar.gz"
      sha256 "52934b2940e0063936bd3d8097f06807a61987f62e00c6520f3811a0a4714005"
    else
      url "https://github.com/rvben/tscribe/releases/download/v0.3.1/tscribe-x86_64-apple-darwin.tar.gz"
      sha256 "99fd8006044af14614a6b3b3bb5db054290a0c6b3798a571ded73b67dde62ed8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/tscribe/releases/download/v0.3.1/tscribe-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76d1adadade63d6ce5fbe4d650486e78d31210626e959319e1c786981dcd3b96"
    else
      url "https://github.com/rvben/tscribe/releases/download/v0.3.1/tscribe-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a5dca75d4a0ecb894299a9e2082a8b24d3aede9288c19ff618faea771f973da"
    end
  end

  def install
    bin.install "tscribe"
  end

  test do
    system "#{bin}/tscribe", "--version"
  end
end
