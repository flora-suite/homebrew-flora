cask "flora" do
  os macos: "darwin", linux: "linux"

  version "0.2.1"

  name "Flora"
  desc "Integrated visualization and diagnostics for robotics"
  homepage "https://flora.fan"

  on_macos do
    sha256 "373ea254fdf6e04b390bef1e194623db864b94210678bbac70fc4852921c8640"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-mac-universal.dmg"

    app "Flora.app"
  end

  on_linux do
    depends_on arch: :x86_64

    sha256 "ebdd53af62a14bdb5438303a6e3e8ca959ecf52ffdb06fa57882f84485d610e6"

    url "https://github.com/flora-suite/flora/releases/download/v#{version}/flora-#{version}-linux-x64.tar.gz"

    binary "flora-#{version}-linux-x64/flora"
  end
end
