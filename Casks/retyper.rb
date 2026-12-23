cask "retyper" do
  version "0.8"
  sha256 "ac2a3b1a321cc8c1bb22023567f38a3079b4207d843e20e6f72d58dec3697f77"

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
