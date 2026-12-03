# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.48.0/langspan-v0.48.0-aarch64-apple-darwin.tar.gz"
      sha256 "a5308c39ed45eabd8a5e1150c92cf9381f174367672b50185edf0cf18ca88206"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.48.0/langspan-v0.48.0-x86_64-apple-darwin.tar.gz"
      sha256 "73e2ee4c9e3f6993aa39daad016f3906f233450cb38ec00cb9fd5d5203d42cc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.48.0/langspan-v0.48.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "325a268fca9b319a2cd3e06aa05e010561f3056d3f308126ef18447a841c292f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.48.0/langspan-v0.48.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "073d246c7e50d2d0ecddc3c8ac5953ca87c57adc45bc8f288627b0d554d45f7a"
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
