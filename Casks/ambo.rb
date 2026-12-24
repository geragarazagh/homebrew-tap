cask "ambo" do
  version "0.3"
  sha256 "7fe2513ed27599298376dd0fb3cec5281d597c3dce9ee89ebb409f0c82acbca3"

  url "https://github.com/geragarazagh/ambo/releases/download/v#{version}/Ambo.dmg"
  name "Ambo"
  desc "GUI for coding agents"
  homepage "https://geragaraza.com/apps/ambo/"

  livecheck do
    url "https://github.com/geragarazagh/ambo/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Ambo.app"
  binary "#{appdir}/Ambo.app/Contents/MacOS/Ambo", target: "ambo-cli"

  uninstall quit: "com.geragaraza.ambo"

  zap launchctl: "com.geragaraza.ambo.keepawake",
      trash:     [
        "~/.local/share/ambo",
        "~/Library/Caches/com.geragaraza.ambo",
        "~/Library/HTTPStorages/com.geragaraza.ambo",
        "~/Library/Preferences/com.geragaraza.ambo.plist",
        "~/Library/WebKit/com.geragaraza.ambo",
      ]
end
