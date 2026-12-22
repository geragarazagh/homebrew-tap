cask "unwindow" do
  version "0.2"
  sha256 "657d61dd501d01f74cff23248be0b5590d459accb19f512751a912d422131dd3"

  url "https://github.com/geragarazagh/unwindow/releases/download/v#{version}/Unwindow.dmg"
  name "Unwindow"
  desc "Window hider"
  homepage "https://geragaraza.com/apps/unwindow/"

  livecheck do
    url "https://github.com/geragarazagh/unwindow/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "unwindow-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Unwindow.app"
  binary "#{appdir}/Unwindow.app/Contents/MacOS/Unwindow", target: "unwindow-cli"

  uninstall quit: "com.geragaraza.unwindow"

  zap launchctl: "com.geragaraza.unwindow.login",
      trash:     "~/Library/Preferences/com.geragaraza.unwindow.plist"
end
