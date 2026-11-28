class Afdata < Formula
  desc "Lint, render, and safely edit structured agent-facing data"
  homepage "https://github.com/agentfirstkit/agent-first-data"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.1/afdata-v0.39.1-aarch64-apple-darwin.tar.gz"
      sha256 "c6aa48b203c7f621a57c81821893f5276d078b3389c546a588b8fc2ddd7bef56"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.1/afdata-v0.39.1-x86_64-apple-darwin.tar.gz"
      sha256 "20d1a5103845ff1d58ede9c7dd281e23fba4cfd3bef478cabb2676d3c9bd8cba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.1/afdata-v0.39.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce25677e605cb33b364d154bae54d6a203a6da202eb91303090faf7df3327166"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-data/releases/download/v0.39.1/afdata-v0.39.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b5689cf69f38bcee0d615e58cbf4f81abc8353b9d9f67134ca7db514acc6aa8"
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
