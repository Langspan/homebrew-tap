# Written for each release by scripts/homebrew-formula.sh in
# Langspan/LangSpan.dev; edit that script, not this file.
class Langspan < Formula
  desc "Coordination layer for coding agents working on one feature in parallel"
  homepage "https://langspan.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.0/langspan-v0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "43a36a00604b244858e7bced636364292b6ced28f45c2ebf29bf8307b389dccd"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.0/langspan-v0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "f74eb942c3af49d6d4c32bf9cd9b4fe704c643964611612877cb8302fc3cac44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.0/langspan-v0.31.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64b7206fd0acfe010176a3461d4cb7e02d5ca85d32251eebecd92da18f48f07f"
    end
    on_intel do
      url "https://github.com/Langspan/LangSpan.dev/releases/download/v0.31.0/langspan-v0.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3765b77ec4d93c9fd3fdf24d9569322a977e85e6fc51c683a2c48456eaa3a5c"
    end
  end

  def install
    bin.install "langspan"
  end

  test do
    assert_equal "langspan #{version}", shell_output("#{bin}/langspan --version").strip
  end
end
