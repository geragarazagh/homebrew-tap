cask "fully" do
  version "0.5"
  sha256 "1a737c6a34728bca77b9dd04a8ed351f0436ea43e56c49765fad820ecef115e6"

  url "https://github.com/geragarazagh/fully/releases/download/v#{version}/Fully.dmg"
  name "Fully"
  desc "Window maximizer"
  homepage "https://geragaraza.com/apps/fully/"

  livecheck do
    url "https://github.com/geragarazagh/fully/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "fully-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Fully.app"
  binary "#{appdir}/Fully.app/Contents/MacOS/Fully", target: "fully-cli"

  uninstall quit: "com.geragaraza.fully"

  zap launchctl: "com.geragaraza.fully.login",
      trash:     "~/Library/Preferences/com.geragaraza.fully.plist"
end
