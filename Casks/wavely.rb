cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.5"
  sha256 arm:   "e8a58626353f887bf0d5e744348f1b966d009cfd8689ae726c2c1c1bdd79f0ef",
         intel: "e23dd48910ce283b65582a7dfa94d947e65fef6214643dbaa342b1e558e0361b"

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
