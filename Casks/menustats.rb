cask "menustats" do
  version "0.4.0"
  sha256 "fadd840449bdfadaf0c44c19e0b49cac747221b916efc5ff4941e77339b543cc"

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
