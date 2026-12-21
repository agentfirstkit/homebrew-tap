class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.44.0/afdata-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6c34107d123dbbde3e211d0d8ae43fc955edbd77effd9018ce295098a558055"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.44.0/afdata-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a2037f3926b3722e840c69a08310da2d20a98c8e5651c4e68aa7e2bd1092138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.44.0/afdata-v0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "653675225c33d15f6b1afd6aeccf3fdfc45d6e3a070cbf9908f9c5fe77ceb25e"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.44.0/afdata-v0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa42e2c041ee43e866ecd5b32813d3e759814902a0c425e35b1dccd942989ba8"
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
