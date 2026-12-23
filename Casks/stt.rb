cask "stt" do
  version "0.16"
  sha256 "6998f41d0f2ea0e891d624f82dbd83b134c1d36e1faa32b56d3c76c85162ac9b"

  url "https://github.com/geragarazagh/stt/releases/download/v#{version}/STT.dmg"
  name "STT"
  desc "Dictation"
  homepage "https://geragaraza.com/apps/stt/"

  livecheck do
    url "https://github.com/geragarazagh/stt/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "stt-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "STT.app"
  binary "#{appdir}/STT.app/Contents/MacOS/STT", target: "stt-cli"

  uninstall quit: "com.geragaraza.stt"

  zap launchctl: "com.geragaraza.stt.login",
      trash:     [
        "~/Library/Application Support/STT",
        "~/Library/Preferences/com.geragaraza.stt.plist",
      ]
end
