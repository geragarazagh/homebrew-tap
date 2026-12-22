cask "retyper" do
  version "0.6"
  sha256 "b39c34b9a80cec1f9724646391ff466920a0493ef0bb05c97a5b9d3eb60d07a5"

  url "https://github.com/geragarazagh/retyper/releases/download/v#{version}/Retyper.dmg"
  name "Retyper"
  desc "Keyboard layout fixer"
  homepage "https://geragaraza.com/apps/retyper/"

  livecheck do
    url "https://github.com/geragarazagh/retyper/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "retyper-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Retyper.app"
  binary "#{appdir}/Retyper.app/Contents/MacOS/Retyper", target: "retyper-cli"

  uninstall quit: "com.geragaraza.sourcekey"

  zap launchctl: "com.geragaraza.sourcekey.login",
      trash:     [
                   "~/Library/Application Support/Retyper",
                   "~/Library/Application Support/SourceKey",
                   "~/Library/Preferences/com.geragaraza.sourcekey.plist",
                 ]
end
