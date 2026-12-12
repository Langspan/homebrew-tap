# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.2/langspan-v0.59.2-aarch64-apple-darwin.tar.gz"
      sha256 "6f2580ab72cab1a86065b052719d295006a7fc04eabd4f3c34555808c170d301"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.2/langspan-v0.59.2-x86_64-apple-darwin.tar.gz"
      sha256 "ec89291040c31e273b06a07d6b07904dc1add4a960ee54fe095ee2dfd7f030de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.2/langspan-v0.59.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "790b140ac289c3776ec540cfa2484e3ef52e5ff7451b0c6e4ec4f76ca9a0ef20"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.2/langspan-v0.59.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "211b2c68706ba1c0e37c86563a1cb4f745936599fc6e4bbd375864e489d632ef"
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
