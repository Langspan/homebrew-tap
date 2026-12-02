# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.34.0/langspan-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "098e155f2a5ab0746c7e10fa587941be8801c114ec586c6d01aeb4fcaa2a9af5"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.34.0/langspan-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "a5ed26976c4e5fb057c8ed062a4ade61d1efef93a1db2d1da1210faa6c912d08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.34.0/langspan-v0.34.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0afd04eac1e1889de9d87b4142a8005ea036cc2ead0901bae98102642b878c90"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.34.0/langspan-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "810e7cbe49894f8742c6794c5b45f21e767ab895b993ad96bbaaed634a77c882"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
