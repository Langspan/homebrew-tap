# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.42.0/langspan-v0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "c352a3b169f2bdeb7fcf3d89382c7f4cc359b67350e81054a285674e2bbabef2"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.42.0/langspan-v0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "671d38aca95feb7845d4fa8d9b733e9f55551315f912beec1bfea226960b4590"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.42.0/langspan-v0.42.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5041dfa97a06f4743db29cabaf319eb07adaa71c82a2759085911657b5427c1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.42.0/langspan-v0.42.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8671cd33bf8666e62dd72c2696325dd81cbb58919754664f22c4791cf6602ded"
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
