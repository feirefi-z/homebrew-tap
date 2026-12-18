class AgentSwitch < Formula
  desc "Run Claude Code on several subscriptions from one machine"
  homepage "https://github.com/feirefi-z/agent-switch"
  url "https://github.com/feirefi-z/agent-switch/releases/download/v0.6.0/agent-switch-0.6.0.tgz"
  sha256 "7285fa19de55c7f9b6193b812b5e999414809f1fd1087e9645fcd5ea31011ec7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Connect `claude` in your terminal, then open the page:
        agent-switch setup
        agent-switch ui
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-switch --version")
    ENV["AGENT_SWITCH_STATE_DIR"] = testpath/"state"
    assert_match "claude()", shell_output("#{bin}/agent-switch shell-init bash")
    assert_match "Main", shell_output("#{bin}/agent-switch list")
  end
end
