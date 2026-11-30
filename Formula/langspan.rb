# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.24.0/langspan-v0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f5b1d08e295cf0570db7d46800ad129d94923b40044e153122d1e3673a8792f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.24.0/langspan-v0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "95dff5ab48ea2985f9088e7ec834c83aebcd55d401a90fdeae64cb6f22ac46fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.24.0/langspan-v0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d67587eade9e76940891dbf52ffd1d545586325fdafac4a7d668d8791137eeba"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.24.0/langspan-v0.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c504a71988ce1790166282d4619ffa9585f0a2a78179516030c390bc7f86d31"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
