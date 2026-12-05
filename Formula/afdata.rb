class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.41.0/afdata-v0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "81c3500d47b9b9bbbaf4e08733fe26680e214baed1d22ef74fba3cf81ad4ebe1"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.41.0/afdata-v0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa41486eaae4dec477b32698374834abf6d520621913463de66340471ed12d14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.41.0/afdata-v0.41.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "731dab892221e2d58c6306366076ae2392c959e31bb015b6560349d79032b739"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.41.0/afdata-v0.41.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b299793f8b79925c86128b1dedb10e018053adaf5500b32b18328a9a189b38c5"
    end
  end

  def install
    bin.install "afdata"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/afdata --version")
    (testpath/"valid.json").write(%({"duration_ms":25}\n))
    system bin/"afdata", "lint", testpath/"valid.json"
  end
end
