# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.0/langspan-v0.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "3760770d8d350a2145887b37a56d99cab6ccfb3fa0205ad520534e9a59f2f3ce"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.0/langspan-v0.47.0-x86_64-apple-darwin.tar.gz"
      sha256 "a2dbbae1b4b65edf165a1f455f425df030da6c7d770c535549eedb5ee7786b0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.0/langspan-v0.47.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7b833c947ee613c4956161f1b39b61a2edcbef1764c6ef87e9c289557b19f78"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.0/langspan-v0.47.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc1221f82fa0f22c10fdef915c6f213e6865556497c2a8445344b21b2badef3e"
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
