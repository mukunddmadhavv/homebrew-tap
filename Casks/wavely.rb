cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.3"
  sha256 arm:   "7d38c9e001c36da8c47fd1d01e4e559aade4f6aafe0dcf40a7a9bebb62a944e7",
         intel: "a28d98fa369dc8e5d12a3ea600398257557f0edc12a775852ee0fb5ae6e0185c"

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
