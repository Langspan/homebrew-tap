# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.41.0/langspan-v0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "0f7369e316fe8b942766ce00b65f01bc0e5f34464278f3f4c4b55ba1e61639a1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.41.0/langspan-v0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d6fd6ae078e184947b00e687b1f7820d408c3355a44639bf76170ca2c528a2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.41.0/langspan-v0.41.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "976ca7f04ae0ba9ae849b9c930055dfcf404d84df048140ad94c8d4f9cb0aa08"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.41.0/langspan-v0.41.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98899ea0dab9f86782ace4425f3a106cc57f6c2e6087ba302ed609f4c79fc7c1"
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
