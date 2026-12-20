cask "clausage" do
  version "0.2.0"
  sha256 "b1babb96f8afbd8acf23e0fa0eebc8721620d8707bf3bf305db610b294c98742"

  url "https://github.com/ckolpeter/clausage/releases/download/v#{version}/Clausage-#{version}-mac-universal.dmg"
  name "Clausage"
  desc "Unofficial floating widget for Claude subscription usage limits"
  homepage "https://github.com/ckolpeter/clausage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Clausage.app"

  zap trash: [
    "~/Library/Application Support/Clausage",
    "~/Library/Logs/Clausage",
    "~/Library/Preferences/io.github.ckolpeter.clausage.plist",
  ]

  caveats <<~EOS
    Clausage is not notarized by Apple yet. On first launch macOS says it
    can't verify the app: click Done, then open System Settings → Privacy &
    Security and click "Open Anyway". (macOS 14 and earlier: right-click the
    app in /Applications and choose Open.)
  EOS
end
