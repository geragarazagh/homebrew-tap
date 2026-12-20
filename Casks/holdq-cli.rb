cask "holdq-cli" do
  version "0.4"
  sha256 "1e49cf5620435daee666727eee875a36c801ac3e8a1d1c221139c0f685c3c476"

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
