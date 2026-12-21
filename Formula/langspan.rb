# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.5/langspan-v0.67.5-aarch64-apple-darwin.tar.gz"
      sha256 "367e9a75e1defcdd08ddccefad3172922aa0efb6e6f93be81acd890c40439f2f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.5/langspan-v0.67.5-x86_64-apple-darwin.tar.gz"
      sha256 "2285bc0308b3302d8a35eac0e397ebafb3827ec6c41bd984a9224c6cae533ffd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.5/langspan-v0.67.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8440bdf7e37163e23fe8c3601c00d097f55fbaea2a69b549022d8c656667425"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.5/langspan-v0.67.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8301d8a965a89e13558dcbf25eee6db098ab7d269dbf892626eaa3994d2ae4d1"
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
