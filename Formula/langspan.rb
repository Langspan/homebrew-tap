# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.52.0/langspan-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "d33f10b5973fad312f9e94d1168e1ab891b95e5bfbe9e8a133890237251967e5"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.52.0/langspan-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "65dd99959a9321da70372c52b21076291bab6c356559c9792e8b7b09cecc036b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.52.0/langspan-v0.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a52a7cb2392c0c9753c910b5c787c7928721fb56d4887aa74b82aba7dd79df0e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.52.0/langspan-v0.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2d2b7040f27277f0f241196fdaead85ce0dfb2ce52da29ff230db417b3a2b40"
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
