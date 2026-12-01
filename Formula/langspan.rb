# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.4/langspan-v0.31.4-aarch64-apple-darwin.tar.gz"
      sha256 "d05d367c82334dbdb92cc1f1c50638f97b142a24b3c8af746b36e64ad11c3073"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.4/langspan-v0.31.4-x86_64-apple-darwin.tar.gz"
      sha256 "fe398df0901a77562fffa3b0215f803c5cc893abab230b1ccd979a2c5775c121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.4/langspan-v0.31.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f939506d3b0d0a251c74682dabb56e485f3c0aac8fb85e28f8a32d26d41b79d4"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.4/langspan-v0.31.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6060b7b508184988ed1573cfa0ea88125b49f5f14a63a8e514910c1899978ed"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
