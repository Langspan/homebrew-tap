# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.73.0/langspan-v0.73.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c3a9c910b07ada1001b69fc18e7a8a1016f4dd2b16da4721ce253a8e50f23b6"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.73.0/langspan-v0.73.0-x86_64-apple-darwin.tar.gz"
      sha256 "af9099e12654c04fc62bec1913982c58dccaa4a9bf5a3413180137f2cd4d6f68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.73.0/langspan-v0.73.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ae725c8b6fc036c79049cdb7f4ae64e5bac855402e03ce280a35410cfa5ea1d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.73.0/langspan-v0.73.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26daed830af4b0419ac5a8d326f5eff377d18939e62f62b0da382493584c5b5d"
    end
  end

  def install
    quiet_system "./langspan", "--version"
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan setup"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
