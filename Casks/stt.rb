cask "stt" do
  version "0.19"
  sha256 "e520e0e3768451a1c907da6052424e99b7752d258bf40d53981874144c167cb4"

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
