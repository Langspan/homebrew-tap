# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.37.0/langspan-v0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "101f4dd44949952de4ee28309bbd9f85820071f291c43126f9f646b3a10968bb"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.37.0/langspan-v0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "dcd40514c3405af399b808ec990b3815ed0453964e3ede7c8d0a1a0bde28b62b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.37.0/langspan-v0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e257ecd2341f2f6ad1a774a9896c219d4ef276467bf67cd90d839d53059cfcf3"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.37.0/langspan-v0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fda5d6bd3c379d424d23f983603838957d08e9ebadd5c813e9c7bd40b0fa7a7c"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
