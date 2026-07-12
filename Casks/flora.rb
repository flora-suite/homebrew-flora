cask "flora" do
  os macos: "darwin", linux: "linux"

  version "0.1.0"

  name "Flora"
  desc "Integrated visualization and diagnostics for robotics"
  homepage "https://flora.fan"

  on_macos do
    sha256 "b3107ee59ddc4952baf35d6dad3d0d94c967fae4e4fcdc97ad5e31207f217298"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-mac-universal.dmg"

    app "Flora.app"
  end

  on_linux do
    depends_on arch: :x86_64

    sha256 "6549a5d9df4ce28ad4ef2ff8c1d33c362a9e63c1082c98f7afe7dc7d37549556"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-linux-x64.tar.gz"

    binary "flora-#{version}-linux-x64/flora"
  end
end
