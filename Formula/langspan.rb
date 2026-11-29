# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.0/langspan-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "2df8bebe7cdf8a78c88328e1a4cf457b4397f4b6b981bab3d5ab0b8eb1cd433f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.0/langspan-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "7ef9c1e384291a1c42f3d8d017cc86e62e0d9a8a0b63df403644f8fae685c1f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.0/langspan-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b1927acec2033827f5eac4f08891c51d6561be4405d2d122149f54c69e22626"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.0/langspan-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76c66929e0c00bcfdd62f272a2f818dbaa92545330dde9054bd5bb43cddaa582"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
