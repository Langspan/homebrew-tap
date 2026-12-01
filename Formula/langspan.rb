# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.0/langspan-v0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "db434837cdbe92baff674f2d79837f237eb844eafad83eeb3130393d3ccb39ee"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.0/langspan-v0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f18dabfb81e381c57d3bbc8349f4415b06f00ca1b7eb24f8722cd2ba7ca47aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.0/langspan-v0.32.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "477711c49e0ee9074fb1eb74a263fdf970d02366509a9707c2596f016ae6bf72"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.0/langspan-v0.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58bb2ae4b2744128e7c013ae4f0c003c0336687b6764eb466c5e99ea440a4c77"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
