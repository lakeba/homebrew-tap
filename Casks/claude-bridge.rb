cask "claude-bridge" do
  version "0.7.0"
  sha256 "0f668ee1991384ab190bf001d38fa19dc24cbbb9b30158f15b742a1f81968dc2"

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
