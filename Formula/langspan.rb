# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.0/langspan-v0.74.0-aarch64-apple-darwin.tar.gz"
      sha256 "7576a2e5579cc3ca58a2e5122b8e5d041c5601f39c025942c7bbd516d3ddca42"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.0/langspan-v0.74.0-x86_64-apple-darwin.tar.gz"
      sha256 "5af9e0c4d24f2e51e25bf446b9c8727814e70191732fce7807f2d904a9b5925c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.0/langspan-v0.74.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32a87af2ee05fc484f4ec9bce0729f218852073f1c7df634fc2fa845c678eed3"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.0/langspan-v0.74.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "485defbf140a40fd2fa059b9c1b32e8a35e1456aa9cfa944c6c148a1e5f77492"
    end
  end

  def install
    quiet_system "./langspan", "--version"
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan setup"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
