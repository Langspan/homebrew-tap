# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.5/langspan-v0.31.5-aarch64-apple-darwin.tar.gz"
      sha256 "3a8c7b0585b641e729418facf6dbc12f7b812f48b57ae1255e3672e811f47400"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.5/langspan-v0.31.5-x86_64-apple-darwin.tar.gz"
      sha256 "0ad1c2d76f1e71a27ca67a26708266dc11604c0ec15046d30df5936d5409a222"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.5/langspan-v0.31.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5cdfac01f18e3a59977f2c814ab479dc703ba63ac1d1b18b4e026c394a549d78"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.5/langspan-v0.31.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e008496897c6c24670592395a85028d8cf83247f80c5a50a98daae1257a728d"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
