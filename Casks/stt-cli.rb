cask "stt-cli" do
  version "0.4"
  sha256 "35f42a876aa0e9b3658af4c5b7db1d04cea66af844e61d29d036386af2c48e5b"

  url "https://github.com/geragarazagh/stt-cli/releases/download/v#{version}/STT.dmg"
  name "STT"
  desc "Dictation with no window"
  homepage "https://github.com/geragarazagh/stt-cli"

  livecheck do
    url "https://github.com/geragarazagh/stt-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "stt"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "STT.app/Contents/MacOS/STT", target: "stt-cli"

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/STT.app/Contents/MacOS/STT",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/STT.app/Contents/MacOS/STT",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/STT",
    "~/Library/Preferences/com.geragaraza.stt.plist",
  ]

  caveats <<~EOS
    STT has no window. Start it and open it at login:
      stt-cli start
      stt-cli models
      stt-cli model NAME
      stt-cli login on

    macOS asks for the microphone and for Accessibility; dictation needs both.

    After `brew upgrade --greedy`, run `stt-cli login on` again.
  EOS
end
