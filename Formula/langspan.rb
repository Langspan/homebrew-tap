# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.58.0/langspan-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "7cc2918d9f7f6872c5aeb1f1cccc66589c3a491114cea7061d098a314b13a28e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.58.0/langspan-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "e909e525992cede8821e02c7cb1eb287dc454be9854466c3e758baf434e5bf49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.58.0/langspan-v0.58.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a78416410f85f96ffab01f0f366504e9c247aeb49e494973ceac652615b27f3d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.58.0/langspan-v0.58.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "568911a2bfa6b77d76a3c4ff4788351ed5c0c17f76b922869d47d0ca1fbdcc41"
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
