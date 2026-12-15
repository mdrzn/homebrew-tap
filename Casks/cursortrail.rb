cask "cursortrail" do
  version "0.2.0"
  sha256 "df13e07f65e4ec6d427f3c4c8020e2ad63a6f15211f02f0a656471fcf8ed891b"

  url "https://github.com/mdrzn/cursor-trail/releases/download/v#{version}/CursorTrail.zip"
  name "CursorTrail"
  desc "Motion blur, cursor trails and click highlights"
  homepage "https://github.com/mdrzn/cursor-trail"

  auto_updates true
  depends_on macos: :sonoma

  app "CursorTrail.app"

  uninstall quit: "local.cursortrail"

  zap trash: [
    "~/Library/LaunchAgents/local.cursortrail.plist",
    "~/Library/Preferences/local.cursortrail.plist",
  ]
end
