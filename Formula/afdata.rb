class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.43.0/afdata-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "00a07817036dff770d5eff277db723f53c69e4fffbe75744319e3250787fe877"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.43.0/afdata-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "f92aadaba86983314ec7933815281a73d50a137b76cab0668c76d974ce2670a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.43.0/afdata-v0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03b4be002ad7b06c8e4786c482740886c874a070c4cffdc89bffc7f956715f85"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.43.0/afdata-v0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c781b90546d9c2d36a0ddf51cd22e450c6d3a06dd0d5f7684cae4c21ea9be56c"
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
