class Afui < Formula
  desc "Interfaces agents describe by meaning to work with people live"
  homepage "https://github.com/agentfirstkit/agent-first-ui"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-ui/releases/download/v0.10.0/afui-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "849fec39fa72bf7873851cf3090526330e8d2dbb86e3b5c6ec238de5569f6a12"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-ui/releases/download/v0.10.0/afui-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "ddbedf354bd763ce48058ffb68610500b1b178be789fc905b1419079ab74c235"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/agentfirstkit/agent-first-ui/releases/download/v0.10.0/afui-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b40710462ca5f26e06494423fac9306eaffe1d73b2c3d66b6b2ed430bb2e580b"
    end
    on_intel do
      url "https://github.com/agentfirstkit/agent-first-ui/releases/download/v0.10.0/afui-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "490a162270569c445800276a9bbbc3e04b8b556e755b14a10b608d26350a5e08"
    end
  end

  def install
    bin.install "afui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/afui --version")
    previous_config = ENV["AFUI_CONFIG_DIR"]
    previous_safe_mode = ENV["AFUI_SAFE_MODE"]
    ENV["AFUI_CONFIG_DIR"] = (testpath/"afui-config").to_s
    ENV["AFUI_SAFE_MODE"] = "0"
    begin
      event = testpath.cd do
        system bin/"afui", "frontend", "init", "inspector", "panel",
               "--scope", "workspace", "--frontend-id", "smoke"
        JSON.parse(shell_output("#{bin}/afui frontend check inspector panel --scope workspace"))
      end
      assert_equal "result", event.fetch("kind")
      assert_equal "frontend_check", event.fetch("result").fetch("code")
      assert_equal "smoke", event.fetch("result").fetch("frontend_id")
      assert_equal "disabled", event.fetch("result").fetch("status")
      manifest = JSON.parse((testpath/".afui/frontends/inspector/panel/frontend.json").read)
      assert_equal "smoke", manifest.fetch("frontend_id")
      assert_equal "1.0", manifest.fetch("ui_api_version")
    ensure
      ENV["AFUI_CONFIG_DIR"] = previous_config
      ENV["AFUI_SAFE_MODE"] = previous_safe_mode
    end
  end
end
