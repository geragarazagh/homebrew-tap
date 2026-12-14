cask "pixlift-cli" do
  version "0.3"
  sha256 "131fe0de90777a00251b29812b2c606a802ccbf7f4e43797fc9a74048b1b8c8a"

  url "https://github.com/geragarazagh/pixlift-cli/releases/download/v#{version}/Pixlift.dmg"
  name "Pixlift"
  desc "Screenshots and screen recording with no window"
  homepage "https://github.com/geragarazagh/pixlift-cli"

  livecheck do
    url "https://github.com/geragarazagh/pixlift-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "pixlift"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "Pixlift.app/Contents/MacOS/Pixlift", target: "pixlift-cli"

  # `login off` clears the login item and leaves the app running unwatched; `stop` then quits it (brew's quit
  # needs System Events, which a terminal may not be allowed to drive).
  uninstall early_script: {
              executable:   "#{staged_path}/Pixlift.app/Contents/MacOS/Pixlift",
              args:         ["login", "off"],
              must_succeed: false,
            },
            script:       {
              executable:   "#{staged_path}/Pixlift.app/Contents/MacOS/Pixlift",
              args:         ["stop"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/Pixlift",
    "~/Library/Caches/com.geragaraza.pixlift",
    "~/Library/Preferences/com.geragaraza.pixlift.plist",
  ]

  caveats <<~EOS
    Pixlift has no window. Start it and open it at login:
      pixlift-cli start
      pixlift-cli login on

    macOS asks for Screen Recording at the first capture.

    After `brew upgrade --greedy`, run `pixlift-cli login on` again.
  EOS
end
