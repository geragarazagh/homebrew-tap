cask "holdq" do
  version "0.7"
  sha256 "dccdf23fb4782733cc873fc316cda8ccd42446090291ea6dc714bbcebf3a3634"

  url "https://github.com/geragarazagh/holdq/releases/download/v#{version}/HoldQ.dmg"
  name "HoldQ"
  desc "Quit protection"
  homepage "https://geragaraza.com/apps/holdq/"

  livecheck do
    url "https://github.com/geragarazagh/holdq/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "holdq-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "HoldQ.app"
  binary "#{appdir}/HoldQ.app/Contents/MacOS/HoldQ", target: "holdq-cli"

  uninstall quit: "com.geragaraza.holdq"

  zap launchctl: "com.geragaraza.holdq.login",
      trash:     "~/Library/Preferences/com.geragaraza.holdq.plist"
end
