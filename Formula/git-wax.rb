class GitWax < Formula
  desc "Git workflow tools, mostly LLM-powered"
  homepage "https://github.com/Waxmard/git-wax"
  url "https://github.com/Waxmard/git-wax/archive/refs/tags/v9.0.0.tar.gz"
  sha256 "95a205708dce4c21d4b12cf60f4005275395149494a08cf212ba3f7be25a9b4b"
  license "MIT"

  depends_on "python3"

  def install
    libexec.install "bin", "lib"
    (libexec/"python/git_wax").install Dir["python/git_wax/*.{py,txt,conf}"], "python/git_wax/prompts"
    bin.install_symlink libexec/"bin/git-wax"
  end

  test do
    assert_match "anthropic-api", shell_output("#{bin}/git-wax providers")
  end
end
