# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.70.0/langspan-v0.70.0-aarch64-apple-darwin.tar.gz"
      sha256 "14185bc84d096bb7fe7562384d5f8c3ed2645755a4772d48088c455831941ebb"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.70.0/langspan-v0.70.0-x86_64-apple-darwin.tar.gz"
      sha256 "2053106c6f6638d35002ce97f0465245367cd634ed744612b3a4ac170af6c497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.70.0/langspan-v0.70.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e68c7727fcf10c69eed6a81acf3118bbd5f4e579da51ef3089b9a6dae8efb154"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.70.0/langspan-v0.70.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b12e2eea08371e5bd888810da1e9e32ce88f104cdb6ad80d393d43f0a9c0445"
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
