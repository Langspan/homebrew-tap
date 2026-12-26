# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.76.0/langspan-v0.76.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8e6da952339daf64d153ef33ca91ff212983af31070517de00acb1ea11f70d3"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.76.0/langspan-v0.76.0-x86_64-apple-darwin.tar.gz"
      sha256 "55e8bb3b57bd64653ba2c8f5da2dcbcbd87340292ee4cb7128e9a06c5d30cab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.76.0/langspan-v0.76.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "77eac8645a6ada85a7e692628deca4e66745bf7f507687a984afb950c5d4c21d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.76.0/langspan-v0.76.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93f55305586221c6a166aa085ee4a86939ccc75955e8c24125069a9767e5e444"
    end
  end

  def install
    quiet_system "./langspan", "--version"
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan setup"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
