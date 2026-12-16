# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.63.0/langspan-v0.63.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e1121f663073a4682e49af0cda5f1a41981c6763a68aa1c21650e73276b8810"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.63.0/langspan-v0.63.0-x86_64-apple-darwin.tar.gz"
      sha256 "607873681be94803f616036ee545c25250edaffe760b2e9aab79a1a32ebe31ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.63.0/langspan-v0.63.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe3358d49d2f5101ccd088c3a9c94c52bd6569f36396bca66054c03c8ebf3bd2"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.63.0/langspan-v0.63.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e21663187a9aece53359bc7285458a82df369ce0fe2003ea86a0b338e624f87d"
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
