# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.2/langspan-v0.47.2-aarch64-apple-darwin.tar.gz"
      sha256 "a386e2dc27260ece66c9b6cfdacbabf838fd855c5c700729ab39ac7739009e7f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.2/langspan-v0.47.2-x86_64-apple-darwin.tar.gz"
      sha256 "08d0ed887e28c40bcd005fc8f6e4ce03f83050a56d9d1fc8e74e92c498a90117"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.2/langspan-v0.47.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4715c887b2f7784be0555fb2c444ca068637c52c6b61724f472b9fbc13d1a27a"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.47.2/langspan-v0.47.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9934e0172b68049297cb6d968bd274a5183d5386ba5ca152fa6db5901a22c326"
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
