# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.2/langspan-v0.57.2-aarch64-apple-darwin.tar.gz"
      sha256 "532cdbd7d9eabbd7fe88f8bb76cdcb6cdc5788b6bce3b9104fdd7a7ffeb6de92"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.2/langspan-v0.57.2-x86_64-apple-darwin.tar.gz"
      sha256 "4e344df870ce3d3f2feecae4d60e72ea1a545ff5df02a09468174debd3b4094e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.2/langspan-v0.57.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15cdcb151e0116533963ed6909a7fd626960f2669fd997558bedc65b8654ebf7"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.2/langspan-v0.57.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ac50f10b0846408c058e72f9c9794096ea180fe376a2da73bd0c2e5d518b946"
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
