# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.1/langspan-v0.32.1-aarch64-apple-darwin.tar.gz"
      sha256 "960b0f302eaf2cbb93f13ecade512491820753eedd57bdbb2f0bdb3c0c853b59"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.1/langspan-v0.32.1-x86_64-apple-darwin.tar.gz"
      sha256 "021bb233686f6d8bdf9b9b76578e0b6443f22e51433741afdc5c9ed8914c3d20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.1/langspan-v0.32.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fd2a10dff9e1db4745bc06706b9a6cd0a820590d0f79ded566044d6fca66bae"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.32.1/langspan-v0.32.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c486817f859d4b3985cb3fe973fc4aba96a94c54aac86c4af37a5c0f5884b941"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
