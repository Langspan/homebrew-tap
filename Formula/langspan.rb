# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.38.0/langspan-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "1f22dbc635323fc0284152ca0e87143b7fb8891247555864eb4b81af39c33ff1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.38.0/langspan-v0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "435c4d0ff84c27901b737118ff44abe1971bbb2e5a1a6cfc5db51595e763e70f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.38.0/langspan-v0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2b31d6993ac36c7a155f31b3b99e2fdb3f89e459f591efb15e188d36861ce10"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.38.0/langspan-v0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac0faad5449df6cb7223f9733940d2f21ef214b9277c8f07c876598f491aa755"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
