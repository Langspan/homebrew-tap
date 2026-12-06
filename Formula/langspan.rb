# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.0/langspan-v0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4b82ad6516f219ab2adf54195928aba63b548addb8056977bba776cc62390a9"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.0/langspan-v0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "55a7bffc071845b61cc0adc289839f59aa1a2687bdf7b55cd7596a0021e681d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.0/langspan-v0.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41cc64c59df770836a1609aef53da44a95879f8213504d172a3f93953a2a3f92"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.0/langspan-v0.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "917143b450919c0c05ea9f77c092e9f4c7291207dd8d2fe56226ecb46f264304"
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
