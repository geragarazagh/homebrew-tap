cask "retyper" do
  version "0.7"
  sha256 "b3dad2a1d4dee047c56521af395772b1e5a5a820f5b503c25ab578dc4146e82c"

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
