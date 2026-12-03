# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.0/langspan-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "97bc8d2b28be03cacb9dd5efdbdf22d662311db1f8aacdf37922242952b68d82"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.0/langspan-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "27b62826c615af166505484cd212fa8a20ccf29ffeb845ff8701351c2589e19d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.0/langspan-v0.46.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3843db8e3afda0d72e5ffe3d753c7d0db2d06347e38096dd433606c62f60fa22"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.46.0/langspan-v0.46.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17ff692209777fc216ee6c70155de5060c419eaa0b066455c4390e4ce3a80dc8"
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
