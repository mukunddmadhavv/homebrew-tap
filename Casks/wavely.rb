cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "917194391c8bf7e586fd64fdd527a0f49834ef9923252b347c8a40b5b8790208",
         intel: "6dc08699b79ec6c1bd1043db07db3497c5d729a6bf43cf339f279f7fb7951652"

  url "https://github.com/mukunddmadhavv/wavely-releases/releases/download/v#{version}/Outreach-#{version}-mac-#{arch}.dmg"
  name "Wavely"
  desc "Outreach desk for a small team, with an AI agent that works in your own browser"
  homepage "https://github.com/mukunddmadhavv/wavely-releases"

  # The app updates itself, so brew leaves the installed copy alone unless asked.
  auto_updates true
  depends_on macos: ">= :monterey"

  app "Wavely.app"

  zap trash: [
    "~/Library/Application Support/si.memloop.outreach",
    "~/Library/Preferences/si.memloop.outreach.plist",
  ]
end
