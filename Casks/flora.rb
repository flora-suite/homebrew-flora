cask "flora" do
  version "0.1.0"
  sha256 "b3107ee59ddc4952baf35d6dad3d0d94c967fae4e4fcdc97ad5e31207f217298"

  url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-mac-universal.dmg"
  name "Flora"
  desc "Integrated visualization and diagnostics for robotics, available in a browser or on macOS"
  homepage "https://flora.fan"

  app "Flora.app"
end
