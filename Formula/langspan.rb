# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.72.0/langspan-v0.72.0-aarch64-apple-darwin.tar.gz"
      sha256 "d4cddd09c50506c035daa39a49b9a6cbc23220ff2cb5da00b9dc45a7adadebd3"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.72.0/langspan-v0.72.0-x86_64-apple-darwin.tar.gz"
      sha256 "a57c61d426f9d6437fae69061a63a72376322b43f9a12c23159e876a75c53ce3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.72.0/langspan-v0.72.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6394ac9a530449ddab34322cd8d8c1c2180c6894c35fb9257337a1500c3cd91b"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.72.0/langspan-v0.72.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0358e5cad56f5877af7255a23fbcae3ee6e3bd7c56c1ce4cbafb4b9ac339f1a9"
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
