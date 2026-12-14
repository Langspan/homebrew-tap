# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.61.0/langspan-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "5f6357b8b4d289c899676bf0da892b862b5297240b9330d141ee10239fd05068"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.61.0/langspan-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "0bdf194f4475c45a32707e5796d980222a1f412141a57a3a8e75625123360064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.61.0/langspan-v0.61.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07e42923154d5579b2ee87381f35e02c70f5ce0da97b6f4b7f049030bff2d0bf"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.61.0/langspan-v0.61.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d2d09ffe24660a2835db4c0b7226d40240e6618c45f8909ac6f747b5a9c62d9"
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
