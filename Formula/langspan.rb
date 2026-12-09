# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.55.0/langspan-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "f1bf28adfae8c91e39136b364c60537ad656adbaaff6212c2f0d267e9785cbfc"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.55.0/langspan-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "5e0f2c3caa35f10ff274c47bd8761fcae73a97b4b06b297788c87d9e9478ffc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.55.0/langspan-v0.55.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ba8a1da77093b84f35361999e74b55fb748c2ebe364443011ed160e431f89f3"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.55.0/langspan-v0.55.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f5bd8689491628248d52120b344ebdd57d9a1c0482dea8ca98910d78f3ef827"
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
