cask "fully" do
  version "0.4"
  sha256 "05c869b966c67913d14b63661e7e755b890bdfd3f4feb3602a40109f3a5282cc"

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
