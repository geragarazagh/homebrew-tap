cask "retyper-cli" do
  version "0.1"
  sha256 "07c344c0b7e503573faad5441bc2368927f5f680f95525638b030eb400eb138c"

  url "https://github.com/geragarazagh/retyper-cli/releases/download/v#{version}/Retyper.dmg"
  name "Retyper"
  desc "Keyboard layout fixer with no window"
  homepage "https://github.com/geragarazagh/retyper-cli"

  livecheck do
    url "https://github.com/geragarazagh/retyper-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "retyper"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "Retyper.app/Contents/MacOS/Retyper", target: "retyper-cli"

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/Retyper.app/Contents/MacOS/Retyper",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/Retyper.app/Contents/MacOS/Retyper",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/Retyper",
    "~/Library/Preferences/com.geragaraza.sourcekey.plist",
  ]

  caveats <<~EOS
    Retyper has no window. Start it and open it at login:
      retyper-cli start
      retyper-cli login on

    Then turn Retyper on in System Settings > Privacy & Security > Accessibility.

    After `brew upgrade --greedy`, run `retyper-cli login on` again.
  EOS
end
