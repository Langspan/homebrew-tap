# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.1/langspan-v0.64.1-aarch64-apple-darwin.tar.gz"
      sha256 "748576d7cffea3d036af5d205c08215c0bafc6216f764c719af95920c1e48e23"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.1/langspan-v0.64.1-x86_64-apple-darwin.tar.gz"
      sha256 "d3fd899ffcaea7b0434de119d290b331fa75c08a4f2a9489e8bc01ee0b92b15e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.1/langspan-v0.64.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d0165932b8bf9becc5cafd7e67a6f4a6bd70e79b62d81895c8a7bb7cd087273"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.1/langspan-v0.64.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b87e1751c24ecbbee195de87b18e6c1c5d4bfc5f326e34362564faa078c7b680"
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
