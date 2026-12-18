cask "tabgecko" do
  version "0.7.27"
  sha256 "be8e28b840e6c7d1c8369bbc5406bb22fa3a8a24e37e51df7fdd8f1de55cb1ff"

  url "https://github.com/Sucukdeluxe/tabgecko-releases/releases/download/v#{version}/TabGecko-#{version}-mac-arm64.dmg",
      verified: "github.com/Sucukdeluxe/tabgecko-releases/"
  name "TabGecko"
  desc "Dual-engine Chromium and Firefox anti-detect browser with MCP and RPA"
  homepage "https://tabgecko.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "TabGecko.app"

  zap trash: [
    "~/Library/Application Support/TabGecko",
    "~/Library/Caches/de.sucukdeluxe.adbrowser",
    "~/Library/Preferences/de.sucukdeluxe.adbrowser.plist",
    "~/Library/Saved Application State/de.sucukdeluxe.adbrowser.savedState",
  ]
end
