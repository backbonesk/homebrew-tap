cask "quickaskbar" do
  version "1.0.0"
  sha256 "d32080fe387a6b8675791768080d347b8b3124815d970d48cb3318cdb1134352"

  url "https://github.com/backbonesk/quickaskbar-macos/releases/download/v#{version}/QuickAskBar-#{version}.zip"
  name "QuickAskBar"
  desc "Menu bar panel for quick questions to an AI assistant, with web search"
  homepage "https://github.com/backbonesk/quickaskbar-macos"

  depends_on macos: :sequoia

  app "QuickAskBar.app"

  uninstall quit: "sk.backbone.quickaskbar"

  zap trash: [
    "~/Library/Application Support/QuickAskBar",
    "~/Library/Preferences/sk.backbone.quickaskbar.plist",
  ]
end
