# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.0/langspan-v0.67.0-aarch64-apple-darwin.tar.gz"
      sha256 "60778a9207e6cf9c3f076a93874f0d198f38845e415ef6da8fa3cab3cf9b4b3a"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.0/langspan-v0.67.0-x86_64-apple-darwin.tar.gz"
      sha256 "242eaf0643371f0895049a4f427081ecb9959a0aa58b091e1293d0c87f5615af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.0/langspan-v0.67.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fdd1b43085b9f495f6e19c883abbcb409dd244d982890ac4596a0aa0f10c42c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.0/langspan-v0.67.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a598ad380ff665ddf0c7da55217ac6068142f1ca68ef0c96a896df2ea7cbf00"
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
