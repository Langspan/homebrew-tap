# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.22.0/langspan-v0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "5132b623682c04d266fc258a0c981b01ce808318a5df6e2df82666c62a840192"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.22.0/langspan-v0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "c8e3b82adb585c5b12d1919c0a3ae1834eac7f65affcb809650099d763b4f9fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.22.0/langspan-v0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c281b8a4b24468ec8c42f12fc007f9da3bef15f79c67d37900548740fab5e12c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.22.0/langspan-v0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fce7e724f44731ffc376cbc03c1c390c307254287f5ee1e15b0f99aeabefb5d"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
