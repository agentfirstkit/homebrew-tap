class Afslug < Formula
  desc "Deterministic Unicode slugs for filesystem and URL segments"
  homepage "https://github.com/agentfirstkit/agent-first-slug"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.9.3/afslug-v0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "b51e1a0ea7c3eca7294f8c01783dd5d40e33d968d43da4eb8864d0e2eb3721d2"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.9.3/afslug-v0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "5a825337e9d878f1fcd975601672682e944edbf0b26ce5050b829abd05147af5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.9.3/afslug-v0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9eb741c0972670025a4810d2d97632c41fae980b825d9efe6bcb4faa6a56b2bd"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.9.3/afslug-v0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b952ec7d9806757ae31960b41a01fc45c32b72d911ce26421a3108c9dff7d638"
    end
  end

  def install
    bin.install "afslug"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/afslug --version")
    assert_match "hello-world", shell_output("#{bin}/afslug slugify 'Hello, World!'")
  end
end
