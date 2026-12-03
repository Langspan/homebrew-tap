# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.40.0/langspan-v0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ae0b389ae99493fb17069a8442b54e336a3136891e21b6fc1e4e229eb4c79a6"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.40.0/langspan-v0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "6ccc5eaff41afd07e158c24b36262cf430589a55799a5e1e6bb64dd7dde29fb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.40.0/langspan-v0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "87db1b71276813001b88e2b5420180be214a912c67d7757380c3eea1a46e5065"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.40.0/langspan-v0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c8b3b99cfbbe593dc9c62280438258acd9c86c85c420b43af51e8b7b7f93e5f"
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
