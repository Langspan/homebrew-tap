# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.50.0/langspan-v0.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "0de63265b60a440b10ee8191e627e2005b6758a078c3029169ce81a74c7da174"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.50.0/langspan-v0.50.0-x86_64-apple-darwin.tar.gz"
      sha256 "fa89c48a81746192f37d307bf750e3c56dcbd91e52d7474a0b02698a7f200cbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.50.0/langspan-v0.50.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3586b3f2093656553bb4f1cfa5076cf06f395cff03a6a8f8f83bc88497a1280"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.50.0/langspan-v0.50.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ccafa8a89928d016aee1758a796afc85a74ebb74cefd2f35953d02418d03ed6"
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
