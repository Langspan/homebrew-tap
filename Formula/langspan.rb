# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.1/langspan-v0.31.1-aarch64-apple-darwin.tar.gz"
      sha256 "91e4cbafdd317f78b5f9e227ac42181d38e485012edea4ce204cc688c8b0a2ab"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.1/langspan-v0.31.1-x86_64-apple-darwin.tar.gz"
      sha256 "a3e1ce810c483ac8ac449b29a91c2eab6d4e670a5cd3bdf4209d80e17f7c9430"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.1/langspan-v0.31.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6f91bfaf80d7e904971b072d0fcd1ef5372eda5c3071903c71b37d539df12c6"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.1/langspan-v0.31.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e05ad491921f4df6ac6426aba61a37e271f25457874a87b15284b774a6ebb166"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
