# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.1/langspan-v0.67.1-aarch64-apple-darwin.tar.gz"
      sha256 "bf7eb98f9418baf7c637cdd319cbce01262bf542aad03ded891b9d56186da43e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.1/langspan-v0.67.1-x86_64-apple-darwin.tar.gz"
      sha256 "d634485abe4e6a285efc8241f5c8e786f9fca75da8389f98432dd2cb3443e924"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.1/langspan-v0.67.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf905f40d06e52cb22e25af749c746052b59bb049990058e849cddef4b5126ae"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.1/langspan-v0.67.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63e041ede009410d9fdfed8adcc03f31aa65acb35005d2cc80396ca454be5ef0"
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
