# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.1/langspan-v0.65.1-aarch64-apple-darwin.tar.gz"
      sha256 "8f25c92ed3b294068aad93d34227e8ccec179a4160329a26ace5d2bcf0df44be"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.1/langspan-v0.65.1-x86_64-apple-darwin.tar.gz"
      sha256 "120d0a0035464e85cf82dec8e85ea8fe39b961c78c996f35df0866d8f9631274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.1/langspan-v0.65.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e93116f239d409bf49476bf456fc929b1fe84d89d96654bf59531be67a380fe"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.1/langspan-v0.65.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5bcc26444a0f5f38c81eac7a662b1d45ba78d6bd35846406b2330fd6959c975"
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
