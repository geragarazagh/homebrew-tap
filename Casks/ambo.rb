cask "ambo" do
  version "0.2"
  sha256 "ba57c26618084bf0d1fa639a18986fed78f970f87e6d5ae7328fb8941b7b0563"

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
