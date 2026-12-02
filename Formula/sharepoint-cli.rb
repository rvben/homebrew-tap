class SharepointCli < Formula
  desc "Manage SharePoint sites, libraries, and files"
  homepage "https://github.com/rvben/sharepoint-cli"
  version "0.1.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.4/sharepoint-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "3ce7f29e53db949920f07dcb128604ad85f0f3fab7ffc4c94fdcb258dd55c5da"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.4/sharepoint-v0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "43f675a4d1dd7b73825609e036678eb8130abd23409de33842347c4312a7c469"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.4/sharepoint-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9cb25f8630a261d852270370f663b706ce74d4b52bb4e68f308c91c117ca1cd7"
    else
      url "https://github.com/rvben/sharepoint-cli/releases/download/v0.1.4/sharepoint-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff358a1b07a40698c69be1a99840707ead6c323218bfa1ffbfcfbfb3e2295843"
    end
  end

  def install
    bin.install "sharepoint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharepoint --version")
    assert_match "Usage:", shell_output("#{bin}/sharepoint --help")
  end
end
