# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.2/langspan-v0.31.2-aarch64-apple-darwin.tar.gz"
      sha256 "cb655195e46d3f187cba8b69c2b1c8354df968e7eda7a6d603de9e72d7106eb8"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.2/langspan-v0.31.2-x86_64-apple-darwin.tar.gz"
      sha256 "60c62c00789927d54141f90a05f9f12fb6f3130ec1c202492a2e4c9aad89eb5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.2/langspan-v0.31.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fee365dd7154826717f14ac457ea5ac3351be5ae10f7413a72449f9c471cb2c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.2/langspan-v0.31.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "210ec79dc5d335add9eb641f018bf956daa53dff5d2b8b5e807d351277652138"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
