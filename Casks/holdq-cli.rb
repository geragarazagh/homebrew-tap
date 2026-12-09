cask "holdq-cli" do
  version "0.2"
  sha256 "7e263c887b96bb83f9eb1500200695ecbbe63af496646b75f3d87c9536eb0834"

  url "https://github.com/geragarazagh/holdq-cli/releases/download/v#{version}/HoldQ.dmg"
  name "HoldQ"
  desc "Quit protection with no window"
  homepage "https://github.com/geragarazagh/holdq-cli"

  livecheck do
    url "https://github.com/geragarazagh/holdq-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "holdq"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "HoldQ.app/Contents/MacOS/HoldQ", target: "holdq-cli"

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/HoldQ.app/Contents/MacOS/HoldQ",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/HoldQ.app/Contents/MacOS/HoldQ",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: "~/Library/Preferences/com.geragaraza.holdq.plist"

  caveats <<~EOS
    HoldQ has no window. Start it and open it at login:
      holdq-cli start
      holdq-cli login on

    After `brew upgrade --greedy`, run `holdq-cli login on` again.
  EOS
end
