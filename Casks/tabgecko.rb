cask "tabgecko" do
  version "0.7.25"
  sha256 "0386b28aae927168ab199d0427e044f0d48f93dc6dd31a0ed3bda2f562dcf1ef"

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
