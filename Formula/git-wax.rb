class GitWax < Formula
  desc "Git workflow tools, mostly LLM-powered"
  homepage "https://github.com/Waxmard/git-wax"
  url "https://github.com/Waxmard/git-wax/archive/refs/tags/v8.2.0.tar.gz"
  sha256 "0d1ef411015c5ed280d6e3feafa8a6fb28ba832862c675fb84bd5d98d25765b5"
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
