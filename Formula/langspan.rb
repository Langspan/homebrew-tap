# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.0/langspan-v0.65.0-aarch64-apple-darwin.tar.gz"
      sha256 "57cc96c25c41d7031bf989979db54e7b5758135581f26ab6b84a7ff9e130b6ae"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.0/langspan-v0.65.0-x86_64-apple-darwin.tar.gz"
      sha256 "83e35be8f916d8ba1a1ae887ce804f68a33b95865ba0f05449bed19a0f97e178"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.0/langspan-v0.65.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e29a6ccc951bfb0a85dbccfda4aa803479b0450eb6314f4dcf7c28b8d2ac537"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.0/langspan-v0.65.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25eb101a06a8cf32bb7aa14540cffa6539c7e4a180a4c21155334496e89443af"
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
