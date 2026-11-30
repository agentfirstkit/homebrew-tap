class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.40.0/afdata-v0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "a6c5998c4017ef8bf1942cef490890cfbe56b28c4482ca60971127c2d24190c1"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.40.0/afdata-v0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "2f0892d3039d7b1994f8bd3d42bdbaf451b59a3ec3003bc27c5ea82bfaa3f58b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.40.0/afdata-v0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29e96ede1bf0f766a4d81c4aa14ef2ac9a2dbe5b69ca26c1bad7ad1516e6e3d7"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.40.0/afdata-v0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df8cee84db98fa2eeee53a048f89b11e686266a5ffbde4c9d7c778f8647ec72e"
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
