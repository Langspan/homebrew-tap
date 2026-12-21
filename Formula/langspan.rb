# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.4/langspan-v0.67.4-aarch64-apple-darwin.tar.gz"
      sha256 "2d093663e18721a972733f4c77caed6e395003c818222376c16a4f8dea71659a"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.4/langspan-v0.67.4-x86_64-apple-darwin.tar.gz"
      sha256 "6ac2c2cbe43ef091813077d561781c7ff306a1d5d79b6a10ab6225c4526bf235"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.4/langspan-v0.67.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30e91f898fe3421e223d49d594f9137f5cb4cdd5f991868fdc7f614754835bec"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.67.4/langspan-v0.67.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41f2d73087bbaf0ae23f20d394a5a4fa474e9ee935dc7763e8342d4749c7d3f7"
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
