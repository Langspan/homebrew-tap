# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.2/langspan-v0.29.2-aarch64-apple-darwin.tar.gz"
      sha256 "90cd8f84bc37dbf2418737f6a01ca9fccfd0539900ebb0aeb6845208ea46c682"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.2/langspan-v0.29.2-x86_64-apple-darwin.tar.gz"
      sha256 "2baae5a714ae8eaa787725e73fe4aae5e57f4754f6d451cf1325976f54bc803b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.2/langspan-v0.29.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c83cfa77e47482be70a5a1c518dd52519e522b62c6567ed2e430b0a10753cd77"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.2/langspan-v0.29.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d1323333f2939cb616f5a8d2083dedcf18468f147b0961229fdfb168f63e714"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
