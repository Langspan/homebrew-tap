# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.1/langspan-v0.47.1-aarch64-apple-darwin.tar.gz"
      sha256 "e012d1b88d618e9c36e7690550f6a4fe7a50ae9f36f27aa22a9fc60d26021683"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.1/langspan-v0.47.1-x86_64-apple-darwin.tar.gz"
      sha256 "4dc5e549f1ca3f11fdd96a083fec1f5a1340d8f7d88a3b4dfd442e6df06d2fdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.1/langspan-v0.47.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49c292fb06da23804715ae434814ae5ff1fcc8fdc203423d49c1c3fbb2e953b5"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.1/langspan-v0.47.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c70aba944415e1b7fd421e316222fbbb53916305a8f4e97cb9c61731108bdb8"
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
