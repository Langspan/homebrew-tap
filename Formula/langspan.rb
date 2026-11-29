# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.16.2/langspan-v0.16.2-aarch64-apple-darwin.tar.gz"
      sha256 "f6f5fe310b089df53e31d784742ce89b6545c5fab679b86fb5201f80fa590fd2"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.16.2/langspan-v0.16.2-x86_64-apple-darwin.tar.gz"
      sha256 "bd58d09de03b9bd1c325709b7fdbc50c37b2d30095421be3a565f08cec97d2ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.16.2/langspan-v0.16.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9dbeb59bb2d3dd2ce6daa1831eb19a2cf537b32581e973fe679314b465da46ef"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.16.2/langspan-v0.16.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c225f165d821e725c9fdda1eaa428b5003c00959bde09c6ed0dcaadbfa9e13cf"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
