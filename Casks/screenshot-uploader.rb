cask "screenshot-uploader" do
  version "4.2.0"
  sha256 "5e2e148ad8664d4d33666a661ea976e14dbd4d5a589a04bd3f3a51121cf96299"

  url "https://github.com/mdrzn/macos-screenshot-uploader/releases/download/v#{version}/ScreenshotUploader.zip"
  name "Screenshot Uploader"
  desc "Upload screenshots over SSH and copy the remote path for Claude Code or Codex"
  homepage "https://github.com/mdrzn/macos-screenshot-uploader"

  auto_updates true
  depends_on macos: :sonoma

  app "Screenshot Uploader.app"

  uninstall quit: "com.mdrzn.screenshot-uploader"

  zap trash: [
    "~/.claude-screenshot-uploader",
    "~/Library/Caches/ScreenshotUploader",
    "~/Library/LaunchAgents/com.mdrzn.screenshot-uploader.plist",
    "~/Library/Preferences/com.mdrzn.screenshot-uploader.plist",
  ]
end
