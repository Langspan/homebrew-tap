# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.2/langspan-v0.18.2-aarch64-apple-darwin.tar.gz"
      sha256 "896ca0b597e00cc67291110540db39fa6e2179c9a01e7d2aba86a12916e84f11"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.2/langspan-v0.18.2-x86_64-apple-darwin.tar.gz"
      sha256 "9707cee8d827d9847d424d1e6d5ae0a75c0a3b5c5ea4d4bc7f4dab37fb9848c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.2/langspan-v0.18.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e916c6d1eaf269caeac1b6fe6542299982485e604b1be8f5dc630d89282e4ac"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.18.2/langspan-v0.18.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b246b2059c366465166d3659516d2f7370fa8d78c356470bd53be9e473709f2"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
