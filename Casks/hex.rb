cask "hex" do
  version "0.6"
  sha256 "640a6e67196d7300b4ecbd4551d9603d996a73e11a53ab23d290134b98a57c08"

  url "https://github.com/geragarazagh/hex/releases/download/v#{version}/HEX.dmg"
  name "#HEX"
  desc "Color picker"
  homepage "https://geragaraza.com/apps/hex/"

  livecheck do
    url "https://github.com/geragarazagh/hex/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "#HEX.app"
  binary "#{appdir}/#HEX.app/Contents/MacOS/HEX", target: "hex-cli"

  uninstall quit: "com.geragaraza.hex"

  zap trash: "~/Library/Preferences/com.geragaraza.hex.plist"
end
