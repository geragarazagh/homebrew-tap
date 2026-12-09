cask "unwindow-cli" do
  version "0.2"
  sha256 "ce17b7e1bb157633d73e50fbc874502226913a01657bc8cff65ed140d95cae05"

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

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/Unwindow.app/Contents/MacOS/Unwindow",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/Unwindow.app/Contents/MacOS/Unwindow",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: "~/Library/Preferences/com.geragaraza.unwindow.plist"

  caveats <<~EOS
    Unwindow has no window. Start it and open it at login:
      unwindow-cli start
      unwindow-cli login on

    For the yellow button and full-screen windows, turn Unwindow on in System Settings > Privacy & Security > Accessibility.

    After `brew upgrade --greedy`, run `unwindow-cli login on` again.
  EOS
end
