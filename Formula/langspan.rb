# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.4/langspan-v0.74.4-aarch64-apple-darwin.tar.gz"
      sha256 "e66223f5ede6a211e5236baa6892c02b4e7c74a9e7b76cd5a1335b3dfc63a426"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.4/langspan-v0.74.4-x86_64-apple-darwin.tar.gz"
      sha256 "94460c671bd54aebc01235d0e61221cd7d5ee29e798b39d2f7a53b5c55065c1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.4/langspan-v0.74.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7fa1b67ac8ed68f62cb8fd489e5c6a28991822d1d371cb2a67fcd50bca4c551"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.74.4/langspan-v0.74.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "780b6edd91a8180fb330b62b1481b9d727e7f1aeb2ca0b574eb79ddc6c88103f"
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
