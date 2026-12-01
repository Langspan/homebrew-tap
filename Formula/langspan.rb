# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.1/langspan-v0.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "c291074258b025f4c98952fbece82196c601ce7379fc55979e398c031d320f13"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.1/langspan-v0.29.1-x86_64-apple-darwin.tar.gz"
      sha256 "6bce1c705ce305c08432a5764900e044d7df5e4b19843be888d210d3b97c927b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.1/langspan-v0.29.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c7fe235df43c4571d4829b5cfec3ea9562677a508a8aedc99732eabfdfd48e6"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.29.1/langspan-v0.29.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c5bfb95eb53066d3d1f010d573d80738d0cd89b22c4ab655c57aa6eb2c08e47"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
