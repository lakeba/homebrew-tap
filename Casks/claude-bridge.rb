cask "claude-bridge" do
  version "0.6.3"
  sha256 "d9b23b38d0bdc938d5bab4fc91f8822908d7192db8c79adf8dd483e5352cf6d7"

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
