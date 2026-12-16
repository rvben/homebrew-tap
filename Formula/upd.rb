class Upd < Formula
  desc "Update dependencies across package ecosystems"
  homepage "https://github.com/rvben/upd"
  version "0.18.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.12/upd-v0.18.12-aarch64-apple-darwin.tar.gz"
      sha256 "298cb093da283fcf25c7afc9a15949ceecac3ecd97703e1a0f262b8fb8f742f6"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.12/upd-v0.18.12-x86_64-apple-darwin.tar.gz"
      sha256 "5234d53c7266a0972e83977af615b26a204726eef1ac092da9c50d8cd4fee263"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/upd/releases/download/v0.18.12/upd-v0.18.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ac861d907a8b4396795f7e830ee2350bde5000c721301764999a0f171890c5f"
    else
      url "https://github.com/rvben/upd/releases/download/v0.18.12/upd-v0.18.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d1c8ef58ceefbee6b24a7d97c9195895edfdf355cdb16a946bf989478bfd587"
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
