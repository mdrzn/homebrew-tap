cask "menustats" do
  version "0.5.0"
  sha256 "2983e4f9f6d6e7b29431b5ee12856db50306b267f749aac4dae48d8a670674eb"

  url "https://github.com/mdrzn/menustats/releases/download/v#{version}/MenuStats.zip"
  name "MenuStats"
  desc "Menu bar system monitor for developers"
  homepage "https://github.com/mdrzn/menustats"

  auto_updates true
  depends_on macos: :sonoma

  app "MenuStats.app"

  uninstall quit: "app.menustats"

  zap trash: [
    "~/Library/Application Support/MenuStats",
    "~/Library/LaunchAgents/app.menustats.plist",
    "~/Library/Preferences/app.menustats.plist",
  ]
end
