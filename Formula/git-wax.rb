class GitWax < Formula
  desc "Git workflow tools, mostly LLM-powered"
  homepage "https://github.com/Waxmard/git-wax"
  url "https://github.com/Waxmard/git-wax/archive/refs/tags/v8.1.0.tar.gz"
  sha256 "b111920aa0847e69cac80b05f47832cc33592a59e67e532bea2a89c246bd279c"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "bin", "lib"
    (libexec/"python/git_ai").install Dir["python/git_ai/*.{py,txt,conf}"], "python/git_ai/prompts"
    bin.install_symlink libexec/"bin/git-wax"
  end

  test do
    assert_match "anthropic-api", shell_output("#{bin}/git-wax providers")
  end
end
