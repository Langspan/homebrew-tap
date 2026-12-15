# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.62.0/langspan-v0.62.0-aarch64-apple-darwin.tar.gz"
      sha256 "5dd71b8fff9a9c51c539c9b17733e6970352390e94666c8f16cfec9cf8392f83"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.62.0/langspan-v0.62.0-x86_64-apple-darwin.tar.gz"
      sha256 "b9b166d500baa53d544a322aa282a98b2be4f04a1bb54a0769b8d49a016c8f87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.62.0/langspan-v0.62.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec451e70f2163d42a4f46d24dd0ef7ea9bb3084e7540ab2c6c8de222eaefef9f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.62.0/langspan-v0.62.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "386cd66d7979788cbb5b2b8b83365dd94c48fde076b34e719136d84ad71458b2"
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
