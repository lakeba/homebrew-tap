cask "claude-bridge" do
  version "0.5.0"
  sha256 "a84225793e22b3b070c8411f9137169d3d4a07e780745f5a4c152b3d93a79de6"

  url "https://github.com/lakeba/claude-bridge/releases/download/v#{version}/Claude-Bridge-#{version}.dmg"
  name "Claude Bridge"
  desc "Run every Claude account side by side and let their sessions work together"
  homepage "https://lakeba.github.io/claude-bridge/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Claude Bridge.app"

  zap trash: [
    "~/Library/Application Support/ClaudeBridge",
    "~/Library/Caches/ClaudeBridge",
    "~/Library/Logs/ClaudeBridge",
    "~/Library/Preferences/io.github.lakeba.ClaudeBridge.plist",
  ]

  caveats <<~EOS
    Claude Bridge isn't notarized by Apple yet. If macOS won't open it, go to
    System Settings → Privacy & Security and click Open Anyway, once.
  EOS
end
