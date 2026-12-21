cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.4"
  sha256 arm:   "c693a44f22804da38648c8a899134f20c073a7c24edbe5056bb0d4ad6ff095a3",
         intel: "c4fb9cc63ee2d90229e67a1cd2f0180720bdb3ccc50b56df518250c3bd824674"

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
