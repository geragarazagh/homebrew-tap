cask "stt" do
  version "0.18"
  sha256 "f3408c2c0e4b9599a0b31ad24de4590da42ff3dfb90f36e1e0b2e425d78d394a"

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
