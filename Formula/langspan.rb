# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.1/langspan-v0.46.1-aarch64-apple-darwin.tar.gz"
      sha256 "43cbd24796ea2a8c4ec9cfa66156a9449032391f9f6b77dd241c1e1455595b72"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.1/langspan-v0.46.1-x86_64-apple-darwin.tar.gz"
      sha256 "e585cec6fe30d958f641cb17d08d067ae0e582c9a13f65e56a1fad635e35cb7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.1/langspan-v0.46.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47009a12f7b22f4fd2fad2902169d2cd4bcf01a8e3cddd5a75cb2e734bedb7c1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.1/langspan-v0.46.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e874d8a8edde03207edb7c1fe21fac7caf478fbd7bd11117a1719c28cee670d5"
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
