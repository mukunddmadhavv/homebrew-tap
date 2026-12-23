cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.6"
  sha256 arm:   "a97530180671a1d79c55657f2f27e633b1bd9025ce1b73b876885936b769a120",
         intel: "c0e750cc2bc1d653f345538a5015620afba6051e78b3099bc9a877a166462874"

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
