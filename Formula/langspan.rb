# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.27.0/langspan-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "c7ce256ab10363b983b4a766a37f8fc23b5a7396dcde379e9aa7e10debb553f9"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.27.0/langspan-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "65bcf94931175062dc5ded0267b79cd8bdd52d483a899f7ca3e1b69c5631a346"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.27.0/langspan-v0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "139ac23662625a82f528f27776042632e3be1a1081367b8cee599a531f1100cb"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.27.0/langspan-v0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3735ae1f82b9eca8f333018f1a29986ed14279303ec2411da9eea5f585b7f75"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
