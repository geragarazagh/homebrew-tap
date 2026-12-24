cask "save-as-markdown-cli" do
  version "0.5"
  sha256 "ede909fab9df0cce8587ea851fd9278b95f13438b4545b1a498206a0711120fd"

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

  # Outside /Applications nothing registers the bundle by itself, and brew's install steps cannot reach Launch
  # Services or PlugInKit (measured 2026-12-09): the user opens the app once (the Services helper) and adds the
  # Safari extension, which opening alone does not register from the Caskroom.
  caveats <<~EOS
    Save as Markdown has no window. Open it once, add its Safari extension, then turn it on in Safari:
      open "#{staged_path}/Save as Markdown.app"
      pluginkit -a "#{staged_path}/Save as Markdown.app/Contents/PlugIns/Save as Markdown Extension.appex"
      save-as-markdown-cli safari-settings

    After `brew upgrade --greedy`, which moves the app, do the same again.
  EOS
end
