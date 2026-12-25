class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.1/afdata-v0.45.1-aarch64-apple-darwin.tar.gz"
      sha256 "654ab3316ced14e5ae32aa3fd7909675665261384fd79ec47111d43432f7f1fa"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.1/afdata-v0.45.1-x86_64-apple-darwin.tar.gz"
      sha256 "e4170ec94507d6747a74698accc870917c9d34ba60c423b5bfc60842a1bf6f67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.1/afdata-v0.45.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7eb07fe6f356906faa1d87148c643ae3d5365de56d493be93fdbeae1e866f6fa"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.45.1/afdata-v0.45.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32fff517f3de4307c67353b6537d9dc10f81c248daa66e33f53d6072fc27d925"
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
