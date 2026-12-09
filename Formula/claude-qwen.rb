class ClaudeQwen < Formula
  desc "Run Claude Code on local GGUF models, EVREN or any Anthropic-compatible API"
  homepage "https://github.com/dikeckaan/claude-qwen"
  url "https://github.com/dikeckaan/claude-qwen/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "b0d21ac6750a5b215e8437eac46edc008680a5884a7877a853d3f4f18c611bb0"
  license "MIT"

  depends_on arch: :arm64
  depends_on "llama.cpp"
  depends_on :macos

  def install
    bin.install "claude-qwen"
    pkgshare.install "chat_template.jinja"
  end

  def caveats
    <<~EOS
      Claude Code is required: https://code.claude.com  (brew install --cask claude-code)

      Download a model and start:
        claude-qwen download unsloth/Qwen3.8-27B-GGUF
        claude-qwen

      Models and logs live in ~/.claude-qwen (override with CLAUDE_QWEN_HOME).
      For MTP speed-up, allow raising the GPU memory limit: claude-qwen setup

      Remote backends: EVREN LLM API is built in (asks for your evren_llm_ key on first use);
      add others to ~/.config/claude-qwen/providers.conf.
    EOS
  end

  test do
    ENV["CLAUDE_QWEN_HOME"] = testpath
    ENV["QWEN_BACKEND"] = "local"
    assert_match version.to_s, shell_output("#{bin}/claude-qwen version")
    assert_match "No models found", shell_output("#{bin}/claude-qwen 2>&1", 1)
  end
end
