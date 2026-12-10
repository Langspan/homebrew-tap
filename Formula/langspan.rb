# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.0/langspan-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "a65f8726ae9a931538730d20572bd1a33773ff707db4b39a3b87d61238ccc3a2"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.0/langspan-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "8fd625b382f3a082dc123ddf7a3e683a2b546b98eed6f18e4ce61a126e119bd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.0/langspan-v0.57.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40d3b167ba9ae9f8958539e7006b3094813a4e91c9e5f951c32a9db463c84b49"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.57.0/langspan-v0.57.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f7a5b350369921f265f2912e30a1c70ca825741a9a09c6d61bd07b42eb9082d"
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
