# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.36.0/langspan-v0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "3950cf4e264920cba4b38983a8a5f62b2f5a1574b976861cb8d0ecd7b66fe26d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.36.0/langspan-v0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "80d59c4c8d431ad4a4a518b623e851f0d031dcb9d1f9a6e26473f8557514d44d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.36.0/langspan-v0.36.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0689a56156a5197138811ea34dc541834fc87f5b6c68cd2ded0f2dc0ea0b94d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.36.0/langspan-v0.36.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed0669111dd35e3dd1bb57a4ce92c93d77b3ae45dd81d2fb0e3092803dcc59cb"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
