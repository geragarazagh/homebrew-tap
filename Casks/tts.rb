cask "tts" do
  version "0.15"
  sha256 "688e6e631e10d64c252048fbb3330d8871dd39d8a3fda386edb231cd2eaf322d"

  url "https://github.com/geragarazagh/tts/releases/download/v#{version}/TTS.dmg"
  name "TTS"
  desc "Text to speech"
  homepage "https://geragaraza.com/apps/tts/"

  livecheck do
    url "https://github.com/geragarazagh/tts/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TTS.app"
  binary "#{appdir}/TTS.app/Contents/Resources/tts", target: "tts"
  binary "#{appdir}/TTS.app/Contents/MacOS/TTS", target: "tts-cli"

  uninstall quit: "com.geragaraza.tts"

  zap trash: [
    "~/Library/Application Support/TTS",
    "~/Library/Preferences/com.geragaraza.tts.plist",
  ]
end
