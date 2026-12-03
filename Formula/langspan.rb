# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.43.0/langspan-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9ae0033aa1429490d5bfcffa3ef5927e6445a9c705e059967e7f565f97c5619"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.43.0/langspan-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "f34fec65f5a288bce36f620fae459eefd7c62ec8691ae72502010807a19b66a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.43.0/langspan-v0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5fe6e39f93b3656f080baa6350e3be6c35bd02e51527136018b1b63c4dffe8d"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.43.0/langspan-v0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db584d69a3b1b1a761de5b7e779af1ed058918cb3edfd5a983e7d606086f7872"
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
