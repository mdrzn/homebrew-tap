cask "screenshot-uploader" do
  version "4.1.0"
  sha256 "5434170edcfbccf7f3d574a98a24f96bd8850c3683a2ea25fe45f776d84448e4"

  url "https://github.com/mdrzn/macos-screenshot-uploader/releases/download/v#{version}/ScreenshotUploader.zip"
  name "Screenshot Uploader"
  desc "Upload screenshots over SSH and copy the remote path for Claude Code or Codex"
  homepage "https://github.com/mdrzn/macos-screenshot-uploader"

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
