# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.23.0/langspan-v0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "a745808c8efeae23dddeb00f21d1b70097f12c33995f209c8ee4a06de204b4cb"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.23.0/langspan-v0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "79606162fa7aa0586b209fa6f03426098bf4373eeff75fe5fdbd0ecf97793f46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.23.0/langspan-v0.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "415a9fe6ca106ba21ba680299c08723c7315432a9b6e61dbad28c076bde11362"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.23.0/langspan-v0.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f39d51253e12b1f74f2ab024aac7e1bcf01945f4e061cccdb9e29a35b48b3903"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
