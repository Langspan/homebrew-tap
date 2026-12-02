# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.33.0/langspan-v0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "bbe1f6264f17cb600a6f00ad6c526095ace4435329606c563fbf7ae396105b81"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.33.0/langspan-v0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "241290da365fc8fabf9265940d9be23bd78d279d27b5ab3d64d91dc665560efb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.33.0/langspan-v0.33.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51d3ae96648b825827d7da4ba4c8967dc83f123b33d501aa27c095d928eb2f07"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.33.0/langspan-v0.33.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c62d1ec2ac6d47c3d443085221673bf397077ebb84c358230cfff22f81cc591"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
