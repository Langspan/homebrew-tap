# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.69.0/langspan-v0.69.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d654f3d684ce2b013461ad0299a1f6745d0b5890fb081c324f36c760666058e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.69.0/langspan-v0.69.0-x86_64-apple-darwin.tar.gz"
      sha256 "f0c88805488cc81b541718f812b6f6e91c6c1bb75d2a688c2d67d27506ed0179"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.69.0/langspan-v0.69.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fdb30e5250f3cbca1b07df4f1a70aaab8dabfb0da16733cbf8767e8c79b7375"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.69.0/langspan-v0.69.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8592eb5f07b024617918b9a8e8805508046ded87201e071ad0be83e9dce78c66"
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
