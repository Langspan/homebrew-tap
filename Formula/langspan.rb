# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.1/langspan-v0.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "b22abe7bffc166d5b6d47cf971d2df6fab743549bd5369186d1d91fd3e25ef49"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.1/langspan-v0.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "d5baf4aa53f46c0689fab897bfcb80a901d1d2e8af941e08ba1daa13c1eb667d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.1/langspan-v0.18.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23190af4e31ad6d54b9a6b60b3b26e7b81481cd8e14fe6533ada80e6a8e458dd"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.1/langspan-v0.18.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65bec07cc87225c2ccf32629e18f3970b3a52c3c644267489524496036a8fad3"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
