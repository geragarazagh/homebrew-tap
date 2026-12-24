cask "save-as-markdown" do
  version "0.5"
  sha256 "6739dd61c6d5b6003e1beffc9a03a2cd3e5c4eed026a8e9976e16f8a96eb0fd1"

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
