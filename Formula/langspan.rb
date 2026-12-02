# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.35.0/langspan-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "8f2e8a77a9cd8188c3623c74b68d008e587b219e4bcc8e42be9d652123a57741"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.35.0/langspan-v0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c0474b7f40e130860e39ad4dca1c7a5804f907f7042102222b65f7cb22750b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.35.0/langspan-v0.35.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e40a6ef38062904c01b36630a91216ee7a4244fae4c08a97104b93cdecba5f7c"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.35.0/langspan-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1fc65d295e4647c19b675273a0383e9af814ca3a62ea5d402ab40d76126cb8a"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
