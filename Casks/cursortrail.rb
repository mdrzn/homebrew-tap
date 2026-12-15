cask "cursortrail" do
  version "0.3.0"
  sha256 "2b543650d6a2020b6bcde74016529021bf8318c656a65ac8a77e16dd882bb06a"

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
