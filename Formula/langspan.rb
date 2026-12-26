# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.75.0/langspan-v0.75.0-aarch64-apple-darwin.tar.gz"
      sha256 "ca158d6dd49c213b9e8ff84e25f58f9e5ac9436b634ddc608be7a62fdeb53182"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.75.0/langspan-v0.75.0-x86_64-apple-darwin.tar.gz"
      sha256 "312f0cadceaf7e2ca2aac9d2bf32a636721ea2b549055cef836868930171f0c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.75.0/langspan-v0.75.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f57bc0cb35f4346c932f416e5c5f303c029c1869e490a583ebda69dbf8ca243"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.75.0/langspan-v0.75.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c346e15ee307d4406eacf4c18681a8212fd78e40db10e236e5622ced414a3b4"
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
