# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.2/langspan-v0.67.2-aarch64-apple-darwin.tar.gz"
      sha256 "158fb8671ef8a05f0d8a1a954dd0c5bd7b41c882e8100c4e142773f721cbbe13"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.2/langspan-v0.67.2-x86_64-apple-darwin.tar.gz"
      sha256 "36f25395ebe669fcaa0443bd4ef010f370c4e3d02a6032947e693b1584ef7d65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.2/langspan-v0.67.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abe069d4116989d672791969c067b182548d92b1142fdc491633aba1744fbcfb"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.2/langspan-v0.67.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50c92daaeac79fadb07e6af28f69119e96eec2e0f6535b370f6c2a1305ff1c64"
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
