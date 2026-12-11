# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.1/langspan-v0.57.1-aarch64-apple-darwin.tar.gz"
      sha256 "d95731d6ca83dec60061b868a1fa60d2940cb505e17859c11e4e898641983a01"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.1/langspan-v0.57.1-x86_64-apple-darwin.tar.gz"
      sha256 "177f6eb70ab5bcf5fb8e0465619590683e95ee68d99ab3b76993fd04c8a065b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.1/langspan-v0.57.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b87265fa4261ac5cc90ec18602a08efd7631fedc2e5df6bc419bf4ac0945516e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.1/langspan-v0.57.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cbc2c1edfd5fa2deb1351d08e82b697a66f88acac572f9045b21beeaab1648a"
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
