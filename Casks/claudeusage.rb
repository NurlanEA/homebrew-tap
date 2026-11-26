cask "claudeusage" do
  version "1.4"
  sha256 "48a62609d98c2f3b21c2b961ef1fe9d41cd01e3ee9a859d7169e39ac1f61a367"

  url "https://github.com/NurlanEA/ClaudeUsage-releases/releases/download/v#{version}/ClaudeUsageBar-#{version}.zip"
  name "ClaudeUsage"
  desc "Menu bar app that shows your Claude plan session and weekly limits"
  homepage "https://github.com/NurlanEA/ClaudeUsage-releases"

  livecheck do
    url "https://raw.githubusercontent.com/NurlanEA/ClaudeUsage-releases/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ClaudeUsageBar.app", target: "ClaudeUsage.app"

  # The app is not notarized yet. Without this, macOS blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ClaudeUsage.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/ClaudeUsage.app"]
  end

  uninstall quit: "com.nurlan.ClaudeUsageBar"

  zap trash: [
    "~/Library/Caches/com.nurlan.ClaudeUsageBar",
    "~/Library/HTTPStorages/com.nurlan.ClaudeUsageBar",
    "~/Library/Preferences/com.nurlan.ClaudeUsageBar.plist",
  ]
end
