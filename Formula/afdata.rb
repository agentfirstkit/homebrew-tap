class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.0/afdata-v0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "0d0ea11e7e005ed258f9e64701e4d6bd6b5b3b3ebb244ba136f7abdd8937a084"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.0/afdata-v0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cae418b9279d046e73ff10f4bea03face0ce6c456669605aca0193b693cb9aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.0/afdata-v0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab2b7a72f02b01bc140b7e239e413578d70fe325a283c4543bb38049b17002c6"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.0/afdata-v0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98d29df22c2e3885778ba032bb2b31605afbb3d36cfee999602ead6875c06814"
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
