cask "grids" do
  version "1.5"
  sha256 "ba678dedfcaf0d68f9a41540dd5d12aa7ab3dcb9a8f1524191811b97b21750b4"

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
