cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "f544dfaf32acc4f67e4f944e4a07ee102632f0eb8f1c528fefe2eed9345af49a",
         intel: "ad547c789d80e089522e9430d61cda1a437b56b783ce3897081261d3d6ab9f06"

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
