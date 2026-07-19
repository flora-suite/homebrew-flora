class FloraAgent < Formula
  desc "Edge agent for syncing ROS recording files to Flora"
  homepage "https://github.com/flora-suite/flora-agent"
  version "0.1.0-rc"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc/flora-agent_0.1.0-rc_darwin_amd64.tar.gz"
      sha256 "e57af433b1a106c90878fd4491cb5803502a7349de60122e8db84260dacfe3da"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc/flora-agent_0.1.0-rc_darwin_arm64.tar.gz"
      sha256 "d6623a4a9510adaf02f38c7e050ca3f792c97a01d77a871fb571076629cf48de"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc/flora-agent_0.1.0-rc_linux_amd64.tar.gz"
      sha256 "15e0cb095d7f4c65f6d58be16d08920da5fe5839a7f1e98ae40d137689c607e0"
    else
      url "https://github.com/flora-suite/flora-agent/releases/download/v0.1.0-rc/flora-agent_0.1.0-rc_linux_arm64.tar.gz"
      sha256 "347249c25b90bbdfbe6f3991dada28566e6485d4202b10f89b596d7e4a781d9c"
    end
  end

  def install
    bin.install "flora-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flora-agent version")
  end
end
