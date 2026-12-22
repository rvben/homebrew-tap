class Cacheferret < Formula
  desc "Find and safely clean developer caches across macOS and Linux"
  homepage "https://github.com/rvben/cacheferret"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.8/cacheferret-v0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "8f3854f71acb63deef8e831886f172912894656d88a152dfb3dbc437aad49a89"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.8/cacheferret-v0.5.8-x86_64-apple-darwin.tar.gz"
      sha256 "f81ef7ce5b4170980cc48120438c6a0e03fd45c36f38ac12879008388f7b95aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.8/cacheferret-v0.5.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d519d2350e1bda8379223b194bba6cb77cb4eaf3a41173fdf7c96632efd26d8"
    end

    on_intel do
      url "https://github.com/rvben/cacheferret/releases/download/v0.5.8/cacheferret-v0.5.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efd59f668c6f17e97f23744073267f996582fc55fb1e1121ceb0a8764326fd84"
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
