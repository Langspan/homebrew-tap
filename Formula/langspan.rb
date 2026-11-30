# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.25.0/langspan-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "841d684c09b78d96c0c8d4064fb48c2fccbd2b130e338e803746f9e3aac07292"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.25.0/langspan-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "16f35c300362dafa8b3be4922c6017472deb4e44a03315e7291d0329561ae215"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.25.0/langspan-v0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c62636322afa1a78880ae078df51d1dbba22eb7a3b6d4d0b8ac94170e9cec1e"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.25.0/langspan-v0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7394838fd6a2b9366145f4873f58512ceefc53c67cd6b81aeff2f6fba45a5d8a"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
