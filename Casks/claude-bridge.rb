cask "claude-bridge" do
  version "0.7.1"
  sha256 "72d05454a46dc2c2d19a15939c88b47d495852ce94eaafe8f59fc807d30433f2"

  url "https://github.com/lakeba/claude-bridge/releases/download/v#{version}/Claude-Bridge-#{version}.dmg"
  name "Claude Bridge"
  desc "Run every Claude account side by side and let their sessions work together"
  homepage "https://lakeba.github.io/claude-bridge/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Claude Bridge.app"

  zap trash: [
    "~/Library/Application Support/ClaudeBridge",
    "~/Library/Caches/ClaudeBridge",
    "~/Library/Logs/ClaudeBridge",
    "~/Library/Preferences/io.github.lakeba.ClaudeBridge.plist",
  ]

end
