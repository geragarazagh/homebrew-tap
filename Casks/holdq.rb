cask "holdq" do
  version "0.5"
  sha256 "0c1cfb60bb0a91f434724553a59b85251fa89ed9a530ef903d2ecbc1319e64bd"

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

  zap trash: "~/Library/Preferences/com.geragaraza.holdq.plist"
end
