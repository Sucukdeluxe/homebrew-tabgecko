cask "tabgecko" do
  version "0.7.36"
  sha256 "c38d039d2654cb57d583d8abf751cca94040c663f96e19d76cef29735938e7c5"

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
