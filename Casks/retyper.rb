cask "retyper" do
  version "0.5"
  sha256 "0956239f8c665156ad2feabee81234de1a169ed20e7df8c5c11a41641f77f855"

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

  zap trash: [
    "~/Library/Application Support/Retyper",
    "~/Library/Application Support/SourceKey",
    "~/Library/Preferences/com.geragaraza.sourcekey.plist",
  ]
end
