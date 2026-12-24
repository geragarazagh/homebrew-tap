cask "unwindow" do
  version "0.4"
  sha256 "8107d71a2e1eece5bf4d632d535e150a179c2a8f64a8cca843d1c7391bcca053"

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
