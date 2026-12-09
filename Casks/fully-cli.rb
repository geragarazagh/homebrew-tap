cask "fully-cli" do
  version "0.1"
  sha256 "7760f4ffe28d278378e97e47a3da99a78f709c1e39baad427cff110469ecddb4"

  url "https://github.com/geragarazagh/fully-cli/releases/download/v#{version}/Fully.dmg"
  name "Fully"
  desc "Window maximizer with no window"
  homepage "https://github.com/geragarazagh/fully-cli"

  livecheck do
    url "https://github.com/geragarazagh/fully-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "fully"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "Fully.app/Contents/MacOS/Fully", target: "fully-cli"

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/Fully.app/Contents/MacOS/Fully",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/Fully.app/Contents/MacOS/Fully",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: "~/Library/Preferences/com.geragaraza.fully.plist"

  caveats <<~EOS
    Fully has no window. Start it and open it at login:
      fully-cli start
      fully-cli login on
      fully-cli double-click-settings

    Turn Fully on when macOS asks for Accessibility, and set the title-bar double-click to No Action.

    After `brew upgrade --greedy`, run `fully-cli login on` again.
  EOS
end
