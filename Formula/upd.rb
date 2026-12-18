class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.0/upd-v0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "99455d5038e8d2437a3a837684325ee18c499a4d030a1ff54efe8bb242156785"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.0/upd-v0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "89bc04510a01906fd2ed07cadefc8757e60a3cec912e98547a414080c5d72aa2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.19.0/upd-v0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a153a033d8bb722910bd1455aae4cca3eb01f5a374bdbe69c8ea17541ff8372a"
    else
      url "https://github.com/rvben/upd/releases/download/v0.19.0/upd-v0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe46f6b072276a3879c24036a8e393fe4998d261a6e3fcef70ee8f32ebff293f"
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
