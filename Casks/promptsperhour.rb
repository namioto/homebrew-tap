cask "promptsperhour" do
  version "0.3.0"
  sha256 "e1977ae566cf05b5e445219ed4d77c97c9ea2dff3284b0e8738f0a43f89294f9"

  url "https://github.com/namioto/promptsperhour/releases/download/v#{version}/PromptsPerHour-#{version}.zip"
  name "PromptsPerHour"
  desc "Menu bar gauge of how actively you drive Claude Code"
  homepage "https://github.com/namioto/promptsperhour"

  depends_on macos: :sonoma

  app "PromptsPerHour.app"

  # Not notarized: drops the quarantine flag in the staged copy before it moves, so the first launch is not blocked
  preflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "."], chdir: "PromptsPerHour.app"
  end

  uninstall quit: "kr.co.dspia.pph"

  zap trash: [
    "~/Library/Application Support/PPH",
    "~/Library/Preferences/kr.co.dspia.pph.plist",
    "~/.claude/settings.json.pph-backup",
  ]
end
