# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.0/langspan-v0.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5b079cadb994ea6d60905772256c36c2314e81ab937cf15cdcc94886d644558"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.0/langspan-v0.49.0-x86_64-apple-darwin.tar.gz"
      sha256 "ae3d7ce5cc9a2036f05dafbb9ce46cdc74e9d483156cc0251a53ee00496f536b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.0/langspan-v0.49.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "961e156e5a34d448d615814fd468412fb9a03e787043b54ac7326ab66d373e8c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.49.0/langspan-v0.49.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4e10249b5c2e1a4da1b1774b77c9a2ff363c00b8334ab35a76dba2ce705a05c"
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
