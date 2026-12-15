cask "tabgecko" do
  version "0.7.24"
  sha256 "922bd3abe90c4685604d96024e9855b894ddfcfdcfaa895a1316fcb3f07cb3f3"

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
