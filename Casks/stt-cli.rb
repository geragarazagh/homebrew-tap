cask "stt-cli" do
  version "0.2"
  sha256 "b0d6334b4e1b8b797059ee86697c2bdf1b3510fb7c7d3506aeb0e21beee0afb7"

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
      stt-cli model whisper
      stt-cli login on

    After `brew upgrade --greedy`, run `stt-cli login on` again.
  EOS
end
