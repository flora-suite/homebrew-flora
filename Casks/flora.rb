cask "flora" do
  os macos: "darwin", linux: "linux"

  version "0.2.0"

  name "Flora"
  desc "Integrated visualization and diagnostics for robotics"
  homepage "https://flora.fan"

  on_macos do
    sha256 "c33d5e8d4d1184b56a2b945f1058b0e448cc525fbe68b77af171f9e8debaa394"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-mac-universal.dmg"

    app "Flora.app"
  end

  on_linux do
    depends_on arch: :x86_64

    sha256 "481521186087e45ed993f9ef97fc41c784e5d84c5e7ca2db13ec5d516e8b6a9b"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-linux-x64.tar.gz"

    binary "flora-#{version}-linux-x64/flora"
  end
end
