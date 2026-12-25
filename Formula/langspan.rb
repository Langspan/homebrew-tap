# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.1/langspan-v0.74.1-aarch64-apple-darwin.tar.gz"
      sha256 "c5e83ddbff6500632b4dd0d015db0268aac26c8c5358ed1cd5f90fdc7664ec21"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.1/langspan-v0.74.1-x86_64-apple-darwin.tar.gz"
      sha256 "db586a861394c7344d2d3181436e272eecc3d4d0a5930b3d5b15f1118a6d3caf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.1/langspan-v0.74.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c8d1e34d3c7d059296d8a880c466330034683776b4aaa83a84b1508f9471ca1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.1/langspan-v0.74.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42e8e87887f53e5a0642331ffc9c323128aa55e5017a41f8865158327cc77200"
    end
  end

  def install
    quiet_system "./langspan", "--version"
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan setup"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
