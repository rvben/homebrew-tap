class Husker < Formula
  desc "MicroVM manager for Firecracker (Linux) and Virtualization.framework (macOS)"
  homepage "https://github.com/rvben/husker"
  version "0.5.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.6/husker-v0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "04bd9e627ebc0732eb0e330e71f52770812f4f8bbee639c762972931b8504e2d"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.6/husker-v0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "65dbeaa7558433754a48fb0c2444831e70a64a5f3da47345d4c075fe5e8f2aec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rvben/husker/releases/download/v0.5.6/husker-v0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2bc73d6302eaac93063796fb7a3fbf180c16bc33af1020979748e183c46725f"
    else
      url "https://github.com/rvben/husker/releases/download/v0.5.6/husker-v0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d35d1eb90a11cb054009b850452ae74bd3b2e262d5b525c38d2970eb74ceb67"
    end
  end

  def install
    bin.install "husker"
  end

  test do
    system "#{bin}/husker", "--version"
  end
end
