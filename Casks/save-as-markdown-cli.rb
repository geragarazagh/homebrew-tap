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

  uninstall signal: [
    ["TERM", "com.geragaraza.SaveAsMarkdown"],
    ["TERM", "com.geragaraza.SaveAsMarkdown.Service"],
  ]

  zap trash: [
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown",
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown.Extension",
    "~/Library/Containers/com.geragaraza.SaveAsMarkdown.Service",
    "~/Library/Group Containers/4PWXU4KC48.com.geragaraza.SaveAsMarkdown",
  ]

  # Outside /Applications nothing registers the bundle by itself, and brew's install steps cannot reach Launch Services
  # (`open` there failed with kLSNoExecutableErr, `pluginkit -a` with «Connection invalid»): the first open is the user's.
  caveats <<~EOS
    Save as Markdown has no window. Open it once, then turn its extension on in Safari:
      open "#{staged_path}/Save as Markdown.app"
      save-as-markdown-cli safari-settings
  EOS
end
