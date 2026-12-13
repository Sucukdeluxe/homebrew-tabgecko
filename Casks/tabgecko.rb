cask "tabgecko" do
  version "0.7.20"
  sha256 "57a0176ea0c9f09cb94bf63d4b00cd8264c2a26e34c1654a6c4bdaccec25cfa2"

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
