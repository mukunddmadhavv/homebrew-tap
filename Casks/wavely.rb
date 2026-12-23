cask "wavely" do
  arch arm: "arm64", intel: "x64"

  version "0.5.7"
  sha256 arm:   "b57235aa20c805a45e2c13131b0a5e765d6932cc5e262711546f7745236bc046",
         intel: "b2dc25f0433b2d9329944366cca1526dafbf5e3a08aa484c3f399f9d6ef3bbdd"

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
