class FloraAgent < Formula
  desc "Edge agent for syncing ROS recording files to Flora"
  homepage "https://github.com/flora-suite/flora-agent"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.1/flora-agent_0.1.0-rc.1_darwin_amd64.tar.gz"
      sha256 "a3940f14fdb20224dab01dc2e7329d94a02b743e7cefe1288c4ca13046bd815f"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.1/flora-agent_0.1.0-rc.1_darwin_arm64.tar.gz"
      sha256 "c80a65d0e91ab0f5b3e7d8cbbe14f523557df31ffb2116622a48d44e3e5d02d8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.1/flora-agent_0.1.0-rc.1_linux_amd64.tar.gz"
      sha256 "bd2fa528d0e10233deca9a15edbcd55ead9d77bf5539a9a1a384401f2afa0da2"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc.1/flora-agent_0.1.0-rc.1_linux_arm64.tar.gz"
      sha256 "85ee656628241698bc8a5816648b67a58916f96922f19e87b623e4f6ae69a4ff"
    end
  end

  def install
    bin.install "flora-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flora-agent version")
  end
end
