# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.0/langspan-v0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "6bac0768509d6b1bd85d7e7fc84838fa388e809ca6f785b2f5f0685b3b73bbf6"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.0/langspan-v0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd491f0604036b88ee9a950d93f852d6e1a509e0ba56b7c964bbff726d39273a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.0/langspan-v0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e48abb4871f7783c3d6c3e73867df29425452329e27d6ed3ebb40d36b6a43fc"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.0/langspan-v0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87a241460cee530711504720016513aae733bbc80a293d2b263adbad94129178"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
