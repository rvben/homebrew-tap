class Cacheferret < Formula
  desc "Find and safely clean developer caches across macOS and Linux"
  homepage "https://github.com/rvben/cacheferret"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.7/cacheferret-v0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "3bc49a0700fe03c13f2688ef652825c33b39b070dfefdbeed67b62499b540512"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.7/cacheferret-v0.5.7-x86_64-apple-darwin.tar.gz"
      sha256 "3974323a1b54b01352f8b9ceaf6cc2ec43b5af9ffe582b56537ab5814f61071d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.7/cacheferret-v0.5.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd641ab91662f1c3b055483dbd5180039d56400d98032b8d7f920976a12fddf1"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.7/cacheferret-v0.5.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "634124ffd3744c12ab17bede574852ae389737c99b9be70841ff49ead031c1e9"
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
