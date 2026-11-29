# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.17.0/langspan-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "11a665d28e4cfa37a793157c25f24c77d2fdba4355778564722f43036bab71a0"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.17.0/langspan-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "31335d5af21c4941a6d4cdc44f4453470522f02d424804193cf8a8a3e423a302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.17.0/langspan-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ec928b3aaa2092a9f40acb6016799580861c2bbf95af707d93ed5d5d772ebab"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.17.0/langspan-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44a370e0ecd96b2eb513176cced258f83d2ab4f5a6779d6bd48981409b11a964"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
