# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.45.0/langspan-v0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e0d334027cc3c06d384f66b1c66602e746d91a75abaf104d0ce0850e94f6465"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.45.0/langspan-v0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec1f1b27a29df2fda384bbe8a4132bddac7abcb00c5f0de8e879884b57a80c85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.45.0/langspan-v0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e300e5162b95a6c49c199ecfb2ccc55ab650732f49615dd30c1b5d0c2e20634"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.45.0/langspan-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a041c81f4252272c3baf5b4cf3bb05ef696d13ad0a0bde97c4aabdf3fbe5c5de"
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
