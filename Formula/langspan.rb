# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.1/langspan-v0.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "b54157ca11704d0c69d6494e39603e693a6421437d69d3d4a21bba6c00c5a92d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.1/langspan-v0.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "a391b2dd6b2157ba90129139c2c14a7b96c01c48e4009d229562b82d726c8c71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.1/langspan-v0.53.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1e63b83b9d1e8121b1b400ce0575181330fac888508b21c4e465dd411c6c07e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.53.1/langspan-v0.53.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3e24ce3404700e47a4a014e0a959be06e9d45d9f79f45094fb91b6bb1905df5"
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
