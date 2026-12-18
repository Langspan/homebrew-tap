# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.0/langspan-v0.64.0-aarch64-apple-darwin.tar.gz"
      sha256 "231bf07190b5ae82b8139bdd7294591f70b1736879b58f9dbe6706bac36c1595"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.0/langspan-v0.64.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba09f57839bb3cf653a11e7c6bd9ba2e45fdd9717a23b628ef9d28ec5336bf68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.0/langspan-v0.64.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d36e2eed5a19d03c54c4f13f7a5afe0d18ca59589d10014e299f1cd0a4d755f2"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.64.0/langspan-v0.64.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f09f486a828940348f55bb683ab1affd3d226b577a16c145a3446d1a51d3e5fd"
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
