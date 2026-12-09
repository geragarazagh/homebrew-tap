cask "save-as-markdown-cli" do
  version "0.1"
  sha256 "3ec08b3d0d04db65027322351b4c94ca1a419f54459e3f05c5cdbb62f1b60f2b"

  url "https://github.com/geragarazagh/save-as-markdown-cli/releases/download/v#{version}/SaveAsMarkdown.dmg"
  name "Save as Markdown"
  desc "Markdown clipper with no window"
  homepage "https://github.com/geragarazagh/save-as-markdown-cli"

  livecheck do
    url "https://github.com/geragarazagh/save-as-markdown-cli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "save-as-markdown"
  depends_on arch: :arm64
  depends_on macos: :ventura

  binary "Save as Markdown.app/Contents/MacOS/Save as Markdown", target: "save-as-markdown-cli"

  # LaunchServices registers the app's Services helper and Safari extension only once the app has been opened.
  postflight do
    system_command "/usr/bin/open", args: ["-g", "#{staged_path}/Save as Markdown.app"]
  end

  uninstall quit: [
    "com.geragaraza.SaveAsMarkdown",
    "com.geragaraza.SaveAsMarkdown.Service",
  ]

  zap trash: [
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown",
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown.Extension",
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown.Service",
    "~/Library/Group Containers/4PWXU4KC48.com.geragaraza.SaveAsMarkdown",
  ]

  caveats <<~EOS
    Save as Markdown has no window. Turn its extension on in Safari:
      save-as-markdown-cli safari-settings
  EOS
end
