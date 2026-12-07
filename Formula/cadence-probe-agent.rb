class CadenceProbeAgent < Formula
  desc "Probe agent for Cadence private-network and edge monitoring"
  homepage "https://status.quantumdev.org"
  version "0.1.0"
  license "AGPL-3.0-or-later"

  bottle do
    root_url "https://github.com/decib3ll/homebrew-tap/releases/download/cadence-probe-agent-v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0d4747ec2d1b88175c755244d3553b456119ad808892e7bea37289f473ff51d7"
  end

  on_macos do
    on_arm do
      url "https://github.com/decib3ll/homebrew-tap/releases/download/cadence-probe-agent-v0.1.0/cadence-probe-agent_0.1.0_darwin_arm64.tar.gz"
      sha256 "e0b6078ecbef19f56ff486139aa4dec10a0fef1314f36ba74620cef1e5de01ef"
    end

    on_intel do
      url "https://github.com/decib3ll/homebrew-tap/releases/download/cadence-probe-agent-v0.1.0/cadence-probe-agent_0.1.0_darwin_amd64.tar.gz"
      sha256 "9d2ed991f80eb1151b04ecd2e298258694ca66ecf025c23ea9a34296fb17dfa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/decib3ll/homebrew-tap/releases/download/cadence-probe-agent-v0.1.0/cadence-probe-agent_0.1.0_linux_arm64.tar.gz"
      sha256 "ac792e87205ec95d4c7e71b38d97f4183f43882eb508d59797f6bac20379cd10"
    end

    on_intel do
      url "https://github.com/decib3ll/homebrew-tap/releases/download/cadence-probe-agent-v0.1.0/cadence-probe-agent_0.1.0_linux_amd64.tar.gz"
      sha256 "651dc2be63dd400e923c89af17e3e170a25712fa9be20e82aa80f6f64b6f385d"
    end
  end

  def install
    bin.install "cadence-probe-agent"
  end

  service do
    run [
      opt_bin/"cadence-probe-agent", "run",
      "--config", "#{Dir.home}/.config/cadence/probe-agent/config.toml",
      "--env-file", "#{Dir.home}/.config/cadence/probe-agent/agent.env"
    ]
    keep_alive true
    log_path var/"log/cadence-probe-agent.log"
    error_log_path var/"log/cadence-probe-agent.err.log"
  end

  test do
    assert_match "cadence-probe-agent", shell_output("#{bin}/cadence-probe-agent version")
  end
end
