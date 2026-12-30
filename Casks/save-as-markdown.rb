cask "save-as-markdown" do
  version "0.6"
  sha256 "d55f8554320fed14a0ca53b23a14c1c6adab19791ffdbf95029db88f266cfe06"

  url "https://github.com/geragarazagh/save-as-markdown/releases/download/v#{version}/SaveAsMarkdown.dmg"
  name "Save as Markdown"
  desc "Markdown clipper"
  homepage "https://geragaraza.com/apps/save-as-markdown/"

  livecheck do
    url "https://github.com/geragarazagh/save-as-markdown/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  conflicts_with cask: "save-as-markdown-cli"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Save as Markdown.app"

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
end
