# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.2/langspan-v0.74.2-aarch64-apple-darwin.tar.gz"
      sha256 "36e74e9e31ddf373558bd7aed936f51c3209dd4c58bff0aa8d12bc81b4fe535d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.2/langspan-v0.74.2-x86_64-apple-darwin.tar.gz"
      sha256 "6a184c7cde2d2ad98fc3dbe313882266965ea48cd74f55c936c83c6b33620251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.2/langspan-v0.74.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "998f060bb0d54f2637ed11ae1c17f399e8f2315c6bd92cad531e5545a78eba2d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.2/langspan-v0.74.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5e132b4ac13eece294d1d710c2d938734be73f3074c17382542582cb42b1321"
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
