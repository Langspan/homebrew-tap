# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.60.0/langspan-v0.60.0-aarch64-apple-darwin.tar.gz"
      sha256 "9b9a07f0f132a0f077bd475c289f61789262569625ddedcf862e2836b67bb10d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.60.0/langspan-v0.60.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f7a7baa8250e45e6246d35c5b9cd69ea025d3526955cd4342aa91cd3e98d191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.60.0/langspan-v0.60.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b1a2babb2f37a3ece0175dc16e10aafd3dd5c9fa0ee0d6ff17dd263c6c4d052"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.60.0/langspan-v0.60.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89f8ae1f6c0699100ed9703d217af68decae5103b19d61c3ca944392577adb25"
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
