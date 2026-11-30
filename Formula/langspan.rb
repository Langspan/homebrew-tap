# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.20.0/langspan-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa48db6a7217255d43688061b8be2a44c9f49464b431c1d455e9bc596983379b"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.20.0/langspan-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "1815f9fbac810d2c5bdaa889ec5da9ee190f5d2380ae7a16e9c27774943c2b88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.20.0/langspan-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49e787d6c088270fd36641a5a1fb1be0d91f39a6c33e5b7bb531b6dcfead0579"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.20.0/langspan-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10e596ba40731026cbb3927d2167906b2dc79b9a3237be9a10dc7a46adf019e9"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
