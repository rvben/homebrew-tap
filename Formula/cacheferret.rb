class Cacheferret < Formula
  desc "Find and safely clean developer caches across macOS and Linux"
  homepage "https://github.com/rvben/cacheferret"
  version "0.5.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.9/cacheferret-v0.5.9-aarch64-apple-darwin.tar.gz"
      sha256 "2c746ccc44bf5932d0f6f41fe230f33593dbd7cb262abac6572c1da7f105ba77"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.9/cacheferret-v0.5.9-x86_64-apple-darwin.tar.gz"
      sha256 "4e594c02c546f10d22a5c5e0680e236afbf203337508f09a8be630fc3baa5cb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.9/cacheferret-v0.5.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2502fc7b833bffbc51cff32a46e56d3fd1611b9d596cb41979a1004116be416"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.9/cacheferret-v0.5.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99e7c4051405bcd5f92457ee02b3babcb48c2ee32ab61a535a4d99ec5d8deabe"
    end
  end

  def install
    bin.install "cacheferret"
    bash_completion.install "completions/cacheferret.bash" => "cacheferret"
    zsh_completion.install "completions/_cacheferret"
    fish_completion.install "completions/cacheferret.fish"
  end

  test do
    assert_match "\"clispec\": \"0.3\"", shell_output("#{bin}/cacheferret schema")
  end
end
