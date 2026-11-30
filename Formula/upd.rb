class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.18.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.8/upd-v0.18.8-aarch64-apple-darwin.tar.gz"
      sha256 "e50566f66c34ddf76e937df82499c168035c0791dbe48497142e5652dc96ca44"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.8/upd-v0.18.8-x86_64-apple-darwin.tar.gz"
      sha256 "29f1a62e7422801065f27d9a95a34cd3bbe7d59aa3e3a6ac100ff2d51cd1976e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.8/upd-v0.18.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "059bd89ba70829a52efb5a4c446ab28d15eeca767c26a5992806c175748b1401"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.8/upd-v0.18.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cee73192a6a4c6bc6740554a4069e3b87717a77b59f97c173c2ea5f03361ecd"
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
