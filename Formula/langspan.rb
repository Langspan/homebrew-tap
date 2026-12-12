# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.0/langspan-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "346a92e8092ccf0309c7e2f57a073ef5c695a30a8e068118c1e9c89e752d0108"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.0/langspan-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "66588383e91a629c278e68ee8ee6b1cf6ccc59a5165b157b7d6b7a1c0df93d6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.0/langspan-v0.59.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8dfe62ef1d290313c7e214d9880a60ef07c007843622ae0b4d00761b0a5d9e34"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.59.0/langspan-v0.59.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3fd4488a1ac59a1a8da4f2ebac00c26f6d0d6c0a7b610c270c4a3463bc44e38"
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
