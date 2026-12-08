# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.54.0/langspan-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "0aa148cc164ae8d2dae99446807c81e2d25f5baf371fe7e44cdc87212c0bb7c0"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.54.0/langspan-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "f21e143b453aaad754eed187900715d6758aae37063427f272fde203ae86ae9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.54.0/langspan-v0.54.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67bd467c3835dfc48a1805b9728ea853939acd1b03cac1c136c6c59c9fec0583"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.54.0/langspan-v0.54.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3b83bfbbcbcaafbf7f162af02df1d303e16cb46e4b3a7e8d694611d0fd73a6e"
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
