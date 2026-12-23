cask "tts" do
  version "0.13"
  sha256 "887ed5aed30793c05faee24c2333abb87389dcb8ea08d5f29705cb75da4a647c"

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
