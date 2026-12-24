cask "grids" do
  version "1.6"
  sha256 "8e710b6e077e3dffe3128c67a05aabcf3e1096d3cc76ce1032c357c4a3ffb7e3"

  url "https://github.com/geragarazagh/grids/releases/download/v#{version}/Grids.dmg"
  name "Grids"
  desc "Grid overlay"
  homepage "https://geragaraza.com/apps/grids/"

  livecheck do
    url "https://github.com/geragarazagh/grids/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Grids.app"
  binary "#{appdir}/Grids.app/Contents/MacOS/Grids", target: "grids-cli"

  uninstall quit: "com.geragaraza.grids"

  zap trash: "~/Library/Preferences/com.geragaraza.grids.plist"
end
