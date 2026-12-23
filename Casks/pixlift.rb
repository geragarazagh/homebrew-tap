cask "pixlift" do
  version "0.7"
  sha256 "4847c5458d7aaf015d57823d7610f3550ff86783a57fd5c71664ec4efa5cf4d9"

  url "https://github.com/geragarazagh/pixlift/releases/download/v#{version}/Pixlift.dmg"
  name "Pixlift"
  desc "Screenshots and screen recording"
  homepage "https://geragaraza.com/apps/pixlift/"

  livecheck do
    url "https://github.com/geragarazagh/pixlift/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "pixlift-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Pixlift.app"
  binary "#{appdir}/Pixlift.app/Contents/MacOS/Pixlift", target: "pixlift-cli"

  uninstall quit: "com.geragaraza.pixlift"

  zap launchctl: "com.geragaraza.pixlift.login",
      trash:     [
        "~/Library/Application Support/Pixlift",
        "~/Library/Caches/com.geragaraza.pixlift",
        "~/Library/Preferences/com.geragaraza.pixlift.plist",
      ]
end
