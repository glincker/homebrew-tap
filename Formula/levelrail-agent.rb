class LevelrailAgent < Formula
  desc "Node agent for Levelrail, a self-hosted deployment platform"
  homepage "https://levelrail.com"
  version "2.1.3"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-agent-darwin-arm64"
      sha256 "e0a03d4cdd934a21350db43d544d278500b4ba554eaf98b4a2600815de913a13"
    end
    on_intel do
      url "https://github.com/glincker/levelrail/releases/download/v2.1.3/levelrail-agent-darwin-amd64"
      sha256 "17c340c799109e8f6b8a846ca231301b4443cdc8f38e70f99e9047d8c03affc3"
    end
  end

  def install
    bin.install Dir["levelrail-agent-*"].first => "levelrail-agent"
    chmod 0555, bin/"levelrail-agent"

    # brew services cannot read an env file, so a wrapper loads it and sets a user-writable state path.
    (bin/"levelrail-agent-service").write <<~SH
      #!/bin/sh
      set -eu
      env_file="#{etc}/levelrail-agent.env"
      if [ -f "$env_file" ]; then
        set -a
        . "$env_file"
        set +a
      fi
      mkdir -p "#{var}/levelrail-agent"
      : "${APP_AGENT_IDENTITY_FILE:=#{var}/levelrail-agent/identity.json}"
      export APP_AGENT_IDENTITY_FILE
      exec "#{opt_bin}/levelrail-agent"
    SH
    chmod 0555, bin/"levelrail-agent-service"
  end

  service do
    run [opt_bin/"levelrail-agent-service"]
    keep_alive true
    working_dir var/"levelrail-agent"
    environment_variables PATH: std_service_path_env
    log_path var/"log/levelrail-agent.log"
    error_log_path var/"log/levelrail-agent.log"
  end

  def caveats
    <<~EOS
      The agent needs a container runtime (Docker Desktop, OrbStack or Lima) and
      is not notarized by Apple.

      To enrol, copy the macOS join command from the Levelrail dashboard (Nodes,
      then Add node) or from `nodes join-token`, and paste it into a terminal.
      It writes the long-lived settings, never the token, to
      #{etc}/levelrail-agent.env and enrols in the foreground. The token expires
      after 15 minutes. Running it again replaces that file, so re-add any lines
      you added by hand.

      When the log prints "enrolled node_id=..." and the node shows as online,
      press Ctrl-C and start it at login with:

        brew services start levelrail-agent

      Do not start the service before this: without a saved identity it exits
      and launchd keeps respawning it.

      State is stored in #{var}/levelrail-agent and logs in #{var}/log/levelrail-agent.log.
    EOS
  end

  test do
    assert_predicate bin/"levelrail-agent", :executable?
    assert_match version.to_s, shell_output("#{bin}/levelrail-agent --version")
    assert_match "APP_CONTROL_PLANE_ADDR", shell_output("#{bin}/levelrail-agent --help")
  end
end
