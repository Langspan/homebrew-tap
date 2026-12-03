# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.1/langspan-v0.44.1-aarch64-apple-darwin.tar.gz"
      sha256 "62596a8154db79b9bebd0386d5e54d68daf351fe6db457eedfcbddc5232ae385"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.1/langspan-v0.44.1-x86_64-apple-darwin.tar.gz"
      sha256 "f7319012115bb578ee3e5d905c672874b551be6331c773edd60a6e001f5e8ad8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.1/langspan-v0.44.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39415770b1048f981b5072b26b88861e77a19e25eaa3778db1b5d5143ef12f34"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.44.1/langspan-v0.44.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "454bc72d929f28e4de6bd96d36fecd2833a0d9be062bb8106e9ca717e40c74a8"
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
