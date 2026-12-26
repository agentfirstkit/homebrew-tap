class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.46.0/afdata-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "b19d9f711efe8b0e9b98152aea07d922e2466b012b972b71b991bb460156e32a"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.46.0/afdata-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "c8a41cc37b20c2e5c4b08caf20ca78a7ec7e4342f7b7e75205f5c26088e70099"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.46.0/afdata-v0.46.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "391929b9fa6863cbc954de6bff1a1f361a8ab9b2728bb86cec506f31ece39488"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.46.0/afdata-v0.46.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "068b3625d46ae4772244899e05b1f777e8ae2264ce289e6ef97e51eea4e4d336"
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
