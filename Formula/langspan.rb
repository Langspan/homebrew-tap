# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.6/langspan-v0.31.6-aarch64-apple-darwin.tar.gz"
      sha256 "2a7ad692e431907a52d37bea3b1fe0897ffd733c3f2592c73587fc7698a41f64"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.6/langspan-v0.31.6-x86_64-apple-darwin.tar.gz"
      sha256 "528a3411a6dd3a9200ddfaa60d8b2f6139cd7bc94e2cdca151d0753cbdacd938"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.6/langspan-v0.31.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a540f782f310cd205f9e578be123799b7c76e720d56e11b6f6e2d48f58d3dee4"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.6/langspan-v0.31.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f46deeeb3de30bcb9a4ae6378669707b5b9b7aeb65c98fde3f91a3991b2ddfe"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
