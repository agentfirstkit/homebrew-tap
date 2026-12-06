class Afslug < Formula
  desc "Deterministic Unicode slugs for filesystem and URL segments"
  homepage "https://github.com/agentfirstkit/agent-first-slug"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.10.0/afslug-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "cf57cf29d1dfcd49155f8bc6c05939cea92fcd0000664b060c8bef609f5f79ff"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.10.0/afslug-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "850716fa741b5ab06e6dcb7c62ffb6e17033fd0e78484be097b4a5d22729b342"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.10.0/afslug-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3470e5ec83a8a085e21a5a623f434b0517ba94b21c65681798aadb2a6bb38fe0"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-slug/releases/download/v0.10.0/afslug-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8fbf6bcf3afb20a3098981ab995b0cf69d3a240446a0bb312a9abfaf733eb92"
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
