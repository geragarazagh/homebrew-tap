cask "canticum" do
  version "0.1"
  sha256 "1502f0a6f9c1f71951d81a2baabcf08ea3888fdd549487069a912efb946cc6d5"

  url "https://github.com/geragarazagh/canticum/releases/download/v#{version}/Canticum.dmg"
  name "Canticum"
  desc "YouTube Music client"
  homepage "https://geragaraza.com/apps/canticum/"

  livecheck do
    url "https://github.com/geragarazagh/canticum/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Canticum.app"
  binary "#{appdir}/Canticum.app/Contents/MacOS/Canticum", target: "canticum-cli"

  uninstall quit: "com.geragaraza.canticum"

  zap trash: [
    "~/Library/Application Support/Canticum",
    "~/Library/Caches/com.geragaraza.canticum",
    "~/Library/HTTPStorages/com.geragaraza.canticum",
    "~/Library/Preferences/com.geragaraza.canticum.plist",
    "~/Library/WebKit/com.geragaraza.canticum",
  ]
end
