# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.1/langspan-v0.68.1-aarch64-apple-darwin.tar.gz"
      sha256 "d9c5938f8ec823ef80f00785c5c076666acd4899702cb073061d06a60a68436f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.1/langspan-v0.68.1-x86_64-apple-darwin.tar.gz"
      sha256 "f8962ea810279c797f847029071fb7c90192762fe5b68c00a8e5235bbc99be71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.1/langspan-v0.68.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb96a3de16a60ef1c2f4d328bedc5669ee983c6641e83730419c5fcf33bdd3d1"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.68.1/langspan-v0.68.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91e8649a159e0e8c30de2212c2959bef3b26f67f1569ad3b37d625db61c57992"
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
