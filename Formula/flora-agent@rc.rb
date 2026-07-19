class FloraAgentATrc < Formula
  desc "Edge agent for syncing ROS recording files to Flora"
  homepage "https://github.com/flora-suite/flora-agent"
  license "MIT"
  keg_only :versioned_formula

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.2/flora-agent_0.1.0-rc.2_darwin_amd64.tar.gz"
      sha256 "a8186a5eb12fcfaecb6c0239592b70c465c2289a1740e7d3b3ca5d80645c2fb0"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.2/flora-agent_0.1.0-rc.2_darwin_arm64.tar.gz"
      sha256 "37295a9622dfc65e6f926793cd415d23b3319275c89d297c62a393bd194b6d11"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.2/flora-agent_0.1.0-rc.2_linux_amd64.tar.gz"
      sha256 "03dcd21d10b9ae29656fbc42f5433be5f78aa7ea1ae312bc050755ca5f88b6fe"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.2/flora-agent_0.1.0-rc.2_linux_arm64.tar.gz"
      sha256 "75c68c34efde259813dec7ab6c92ff649402cd7b459849c3945864ed8fb701d4"
    end
  end

  def install
    bin.install "flora-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flora-agent version")
  end
end
