cask "vidimus" do
  version "0.1"
  sha256 "aae2ffb0fa5c6a8fdc345bca189523ef37c247e8dd4ef628eb9e84a3b3f436d6"

  url "https://github.com/geragarazagh/vidimus/releases/download/v#{version}/Vidimus.dmg"
  name "Vidimus"
  desc "YouTube client"
  homepage "https://geragaraza.com/apps/vidimus/"

  livecheck do
    url "https://github.com/geragarazagh/vidimus/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Vidimus.app"
  binary "#{appdir}/Vidimus.app/Contents/MacOS/Vidimus", target: "vidimus-cli"

  uninstall quit: "com.geragaraza.vidimus"

  zap trash: [
    "~/Library/Application Support/Vidimus",
    "~/Library/Caches/com.geragaraza.vidimus",
    "~/Library/HTTPStorages/com.geragaraza.vidimus",
    "~/Library/Preferences/com.geragaraza.vidimus.plist",
    "~/Library/WebKit/com.geragaraza.vidimus",
  ]
end
