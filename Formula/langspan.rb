# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.66.0/langspan-v0.66.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ca9078f57384074e6c3974bac52061d23de5e995c363b2bca06bea9cb6c3fb5"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.66.0/langspan-v0.66.0-x86_64-apple-darwin.tar.gz"
      sha256 "608dfd62b80314693fbd097af12c1c0d9d8ea9e33f0e52d67505b7cc72270783"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.66.0/langspan-v0.66.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "486d0fda4656f439475d0963fb134c23fc9c5d93f591b13bc7d01fc732d3e191"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.66.0/langspan-v0.66.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4591b40cc62a65e66837cbc6329078405169cc3b5996aeab4c515862ac46001"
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
