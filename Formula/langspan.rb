# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.39.0/langspan-v0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac5e8ddd4509624926a07b9b22973f9440dcb4560500294b12e43e0db05e36c0"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.39.0/langspan-v0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "06e5c1142af8194984ef56ecb0acc1d1bdb1598078514bc9ced3176aaec16b78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.39.0/langspan-v0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e8cd8a716ed9ee0f0397d65d81cd9ddc417ad7b5bf0681ef7d62fef457f5168"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.39.0/langspan-v0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78d4dc05ff61b827ab93a6eb64f64ac3b99bb3105003ca8f1b6d006c9e134314"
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
