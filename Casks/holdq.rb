cask "holdq" do
  version "0.6"
  sha256 "08ce8bb2fd2d3be393edaaed8285689e5e28bc31fa640f756b751a728855a04b"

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
