# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.1/langspan-v0.49.1-aarch64-apple-darwin.tar.gz"
      sha256 "734dd0d5a6e34b0acba0ec287437a04b9f0ebca2c88b3f0dc1cb1e3e98df7875"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.1/langspan-v0.49.1-x86_64-apple-darwin.tar.gz"
      sha256 "ae91c8ec5117ad4ef16b4637e5c8cab771de44ec99207270e387aa5a89693600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.1/langspan-v0.49.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a47772b7682de22885035751aa80a3c7519c13a348f24c7b596846bb14fc49c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.1/langspan-v0.49.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46854af5f3b85358a52b1ed6a539fae5abe38d6b4ca36671c0dbbd4e5857251d"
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
