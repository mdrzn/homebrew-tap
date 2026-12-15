cask "screenshot-uploader" do
  version "4.3.0"
  sha256 "f1a5a6ceb8573c1c911446b1d5045a4331dcfb66086024bdf13e5cf1220fcdde"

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
