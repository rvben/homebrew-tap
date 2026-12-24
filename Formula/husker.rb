class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.11/husker-v0.5.11-aarch64-apple-darwin.tar.gz"
      sha256 "5a490e750aaa29eca5fcb0a3e5a17c4ba82542141e0dad8997d8e1f1e1adbb90"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.11/husker-v0.5.11-x86_64-apple-darwin.tar.gz"
      sha256 "30a9567747d5b2e4c40595156c4715d0b2b02b17f4285f00eeaed07b883a073f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.11/husker-v0.5.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70337a199ddea787ae0381a934350edc267607e205411b64ce41eb8bde58f37d"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.11/husker-v0.5.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a7ab5e28ba034bef27a0f55279daa1ecd4cb1f3d03ebed9be266b7a2aa83896"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
