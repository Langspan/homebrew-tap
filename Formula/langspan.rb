# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.71.0/langspan-v0.71.0-aarch64-apple-darwin.tar.gz"
      sha256 "8001459f0831226eaa028f0ef03da2653658509980f570091eb3945066666b53"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.71.0/langspan-v0.71.0-x86_64-apple-darwin.tar.gz"
      sha256 "424b7c119b89504a4f930a7245a007e67f72d3e9a9c021e2df749b8d621a7f62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.71.0/langspan-v0.71.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8ba4ceb0f439c9bd01c622c9082624394c088b256be6888fb8eb116bbbb342d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.71.0/langspan-v0.71.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36d0dad5a85f9f6b59db104a610d9e0ab7ed16bdbb724fe9ee832db773e9eb31"
    end
  end

  def install
    bin.install "langspan"
  end

  def caveats
    "To connect your coding agents, run: langspan setup"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
