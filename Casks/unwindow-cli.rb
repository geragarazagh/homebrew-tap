cask "unwindow-cli" do
  version "0.1"
  sha256 "3c29f9a16e507c9412a9b308ce35e6e52491eb3d6179c6a7f77a7c554eb0cfe8"

  url "https://github.com/geragarazagh/unwindow-cli/releases/download/v#{version}/Unwindow.dmg"
  name "Unwindow"
  desc "Window hider with no window"
  homepage "https://github.com/geragarazagh/unwindow-cli"

  livecheck do
    url "https://github.com/geragarazagh/unwindow-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "unwindow"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "Unwindow.app/Contents/MacOS/Unwindow", target: "unwindow-cli"

  uninstall early_script: {
              executable: "#{staged_path}/Unwindow.app/Contents/MacOS/Unwindow",
              args:       ["login", "off"],
            },
            quit:         "com.geragaraza.unwindow"

  zap trash: "~/Library/Preferences/com.geragaraza.unwindow.plist"

  caveats <<~EOS
    Unwindow has no window. Start it and open it at login:
      unwindow-cli start
      unwindow-cli login on

    For the yellow button and full-screen windows, turn Unwindow on in System Settings > Privacy & Security > Accessibility.

    After `brew upgrade --greedy`, run `unwindow-cli login on` again.
  EOS
end
