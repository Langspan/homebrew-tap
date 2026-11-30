# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.26.0/langspan-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "dceacf20750c6b173d8db852c8d8d6487b34e2a90a51ce247bd3003d5bc81409"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.26.0/langspan-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "e69430206615c00be46c3b40c05c97e2355c70393b78a451ab2a8e5dd8379f9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.26.0/langspan-v0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34471709bf5ff50b783f48743b5b62a31190b4362795a3249c1b9dbd32fccd9f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.26.0/langspan-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f69a3cb6a48418a1a244175793efe1c2d60fb4b83cdf60263c6194b9d6a77293"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
