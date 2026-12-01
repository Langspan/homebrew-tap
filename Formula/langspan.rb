# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.30.0/langspan-v0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "06f03f82e18aef5f5d245e0512e792afa1a77bbedb0c44b84c9e6d995d0cda46"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.30.0/langspan-v0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "a541ee230d43533cf9820bede792d99d7cc7cee17ccdc77b5aaa60757cd7c5e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.30.0/langspan-v0.30.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d018d96199f09cff491cc22114e31f89faf5e229876956476b046820685bd9b"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.30.0/langspan-v0.30.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e470998bf503bd2376ead35132aecbde4fc516ff1c1f98a3d54f1934fd85bf6"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
