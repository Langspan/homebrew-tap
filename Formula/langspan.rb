# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.2/langspan-v0.65.2-aarch64-apple-darwin.tar.gz"
      sha256 "266ff16b605980c7adfb41620829be02bd203b0da5b982516fae1e3e7c8a31d9"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.2/langspan-v0.65.2-x86_64-apple-darwin.tar.gz"
      sha256 "0bc8c5fb58ee13897c471c4ccc2ee9458c6d34ba8f53d2a009385c50a4ca0e54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.2/langspan-v0.65.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d0d986d667b9b8fdf73aeb73911b576a41638599b439470437f93f825ae0ff4"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.65.2/langspan-v0.65.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5d85512566b11c6065ad3e22dfb02766a085fe80e417d93c62fe0a762a11bbd"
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
