class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.0/afdata-v0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "591cc82ab978c0524bf75fb1a4f0f56beec32fc38134f0a50dac505142c7b900"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.0/afdata-v0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "566693bafb096a8d493120a3358c7f205ae065554dfb5a7e693da569ede01ad1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.0/afdata-v0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "33600c5aedc8cec428c01c52c39bebfb366042f2231a5f61b83e81c8fee3bc6c"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.0/afdata-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b1514a0a2e3a22fd3ea1833e1b2b47105fd2eadcff8bb687596711bee13ec1e"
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
