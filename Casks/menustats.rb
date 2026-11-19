cask "menustats" do
  version "0.3"
  sha256 "facbdb33733a276fa18cdec81b48a46e21871842ba7bf186e638ecf773660c2a"

  url "https://github.com/mdrzn/menustats/releases/download/v#{version}/MenuStats.zip"
  name "MenuStats"
  desc "Menu bar system monitor for developers"
  homepage "https://github.com/mdrzn/menustats"

  depends_on macos: :sonoma

  app "MenuStats.app"

  uninstall quit: "app.menustats"

  zap trash: [
    "~/Library/Application Support/MenuStats",
    "~/Library/LaunchAgents/app.menustats.plist",
    "~/Library/Preferences/app.menustats.plist",
  ]
end
