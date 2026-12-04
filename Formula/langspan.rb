# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.51.0/langspan-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "a14caf63794c19d2fe64523c3861dbd0ea83fd70adb0f3de0da27f4df5368028"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.51.0/langspan-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "614b1406b4a68ff1bb309dea5a338aa0db260221fcc3b2052634bf3ea6eb2b5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.51.0/langspan-v0.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a8c62777b77186085265fc71dec601ca6f352f0a68c67c0b87203d5a529ec04"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.51.0/langspan-v0.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a8d5e82243df4f32d5b949ab7f6c90af33608fb51640a74265685a04261727d"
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
