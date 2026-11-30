# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.28.0/langspan-v0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "810fcc74dcdb3f43ea57b1601de7837dafaf290afe7b88a17a0d3c80f6a10d79"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.28.0/langspan-v0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe731231f5c7ecf0bca85d4efc11c41d2a7dcbccb6433569feccaee87f94983c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.28.0/langspan-v0.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25800ac7c62507eae4cb5099f0dcc67dded57e0f76df2de3d703bb366c9a227c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.28.0/langspan-v0.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c9f6d111ce4d7669802653f8c0068f5dc42de8cceed28e10fcd7fc849b02743"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
