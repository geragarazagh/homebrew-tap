cask "unwindow" do
  version "0.1"
  sha256 "26b445529569db81407f3ec8417ca83882961c34a8af93c264b04524bc53ff9c"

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

  zap trash: "~/Library/Preferences/com.geragaraza.unwindow.plist"
end
