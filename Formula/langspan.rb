# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.21.0/langspan-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "008fffc6d62bb3e8a26071be18fff6b736ab1d35658fa324b8f7796755ba0b13"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.21.0/langspan-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "bfbb80adcb1a3fca24d58fd63a10df260d1e75b40fbd7548264f1f22181e71cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.21.0/langspan-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b74d98da05dd6947ca3260475bc92818b507a1413fae380754001dbf5cc14b0"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.21.0/langspan-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5044b2a97638ba969a512d516fe8b98e3bd4ac6b8f4fe9d6a4c8797d0141b07"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
