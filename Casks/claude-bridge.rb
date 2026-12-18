cask "claude-bridge" do
  version "0.6.0"
  sha256 "6b4ca10ed11722c406ca6534610befcbf579f16969af9a60c9d6b9718f6e747c"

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

  caveats <<~EOS
    Claude Bridge isn't notarized by Apple yet. If macOS won't open it, go to
    System Settings → Privacy & Security and click Open Anyway, once.
  EOS
end
