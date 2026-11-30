cask "promptsperhour" do
  version "0.1.0"
  sha256 "e64bdc178b62f49c7e73aea9d4b35980e632e981b811ad52f8e7d805ab42fe57"

  url "https://github.com/namioto/promptsperhour/releases/download/v#{version}/PromptsPerHour-#{version}.zip"
  name "PromptsPerHour"
  desc "Menu bar gauge of how actively you drive Claude Code"
  homepage "https://github.com/namioto/promptsperhour"

  depends_on macos: ">= :sonoma"

  app "PromptsPerHour.app"

  # Not notarized: drop the quarantine flag so the first launch is not blocked
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/PromptsPerHour.app"]
  end

  uninstall quit: "kr.co.dspia.pph"

  zap trash: [
    "~/Library/Application Support/PPH",
    "~/Library/Preferences/kr.co.dspia.pph.plist",
    "~/.claude/settings.json.pph-backup",
  ]
end
