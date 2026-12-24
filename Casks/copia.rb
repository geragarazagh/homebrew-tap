cask "copia" do
  version "0.11"
  sha256 "22a8e1f3d4ed6633a6562ad1055830855c313b4cf3965374421baa1279217db2"

  url "https://github.com/geragarazagh/copia/releases/download/v#{version}/Copia.dmg"
  name "Copia"
  desc "Clipboard manager"
  homepage "https://geragaraza.com/apps/copia/"

  livecheck do
    url "https://github.com/geragarazagh/copia/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Copia.app"
  binary "#{appdir}/Copia.app/Contents/MacOS/Copia", target: "copia-cli"

  uninstall quit: "com.geragaraza.copia"

  zap trash: [
    "~/.local/share/copia",
    "~/Library/Preferences/com.geragaraza.copia.plist",
  ]
end
