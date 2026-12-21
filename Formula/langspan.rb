# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.0/langspan-v0.68.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c5bac69695551383a3926deda4a9b2e3f4aee46ec79c9dca7cd45947c6ba74f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.0/langspan-v0.68.0-x86_64-apple-darwin.tar.gz"
      sha256 "43bae3cf6ea8acafcf00a600f6a5d9309529d7367b2ab5b434123af214e1a762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.0/langspan-v0.68.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "509ffd5f2795a66cf0eedc06750427f79cc065fd7dc809c9d69353217abd9289"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.0/langspan-v0.68.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1caa8bd1976bc81da1022b3d4f076e7008327fa61549d05d43ceba98458e99e3"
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
