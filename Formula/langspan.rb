# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.56.0/langspan-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "2507aeb31a293b860a1513c58160b7b2311adda3e876544842418f3fea709b11"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.56.0/langspan-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc989c46184a8a9595d037c29f7bf0286aa20ed9ffab4ddc18cc6def48eee2aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.56.0/langspan-v0.56.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "779b43dc852d9ed9edf0135283d8ca3622ffa824d5f0b9644e3013e372bd9396"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.56.0/langspan-v0.56.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d0429b0c33476e33d3a8d3e332b5acf0cac801c4c55bb573fb0c1f5876ef52f"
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
