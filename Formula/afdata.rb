class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.42.0/afdata-v0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "f76c7e01c9eeb17e2b60b6d67c02d5151a1571547aa9336d9d5f7efe32b3614c"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.42.0/afdata-v0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "79acc058bb939380fca7d3f903e0a95eb1cb3004da3e8b270077ca2c8babcc60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.42.0/afdata-v0.42.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10be9fc0f11e6f0fe94ff063ebe060a8fc0dbcdb63955279dc3cde553b497d80"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.42.0/afdata-v0.42.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "760856d66d3ac2625722506b1f0c9744c3fe3346c0f77b782430a32955f715dd"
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
