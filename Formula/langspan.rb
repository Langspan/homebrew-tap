# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.0/langspan-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "28cd191b6586b03d86f1ace4828b768608cdef35039a9d8d81c6d70fec4e9306"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.0/langspan-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe29641ea00aaddcf5ae4fb8f73584cc1e3e22a0df79f2572a4865a08614a0ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.0/langspan-v0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a694728a4ca893551ffcaa99a4257242ee470ffd799f9abdf4855ec14d8ab823"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.0/langspan-v0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "432ed47bd2dabcb94ca4100d92ef5f20e3ec420eabbfb8cc6cfed343e1436eb9"
    end
  end

  def install
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
