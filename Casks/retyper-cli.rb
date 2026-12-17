cask "retyper-cli" do
  version "0.3"
  sha256 "e209eca0e7b8a3b1d0d80bf08a1fa08f339392b5f0de5e5c337b06645f17a9ee"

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
