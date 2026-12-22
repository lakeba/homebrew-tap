cask "crossbay" do
  version "1.5.0"
  sha256 "8c89580f0c2137ddf28662d34ee03bea07d954dc1ba3218f366d77da2dfaca5e"

  url "https://crossbay.app/download/CrossBay-#{version}.dmg"
  name "CrossBay"
  desc "Run every Claude account side by side and let their sessions work together"
  homepage "https://crossbay.app/"

  livecheck do
    url "https://crossbay.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "CrossBay.app"

  zap trash: [
    "~/Library/Application Support/ClaudeBridge",
    "~/Library/Caches/ClaudeBridge",
    "~/Library/Caches/io.github.lakeba.ClaudeBridge",
    "~/Library/HTTPStorages/io.github.lakeba.ClaudeBridge",
    "~/Library/Logs/ClaudeBridge",
    "~/Library/Preferences/io.github.lakeba.ClaudeBridge.plist",
  ]
end
