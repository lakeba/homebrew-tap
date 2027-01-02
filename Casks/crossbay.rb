cask "crossbay" do
  version "2.1.0"
  sha256 "194445e16519ed5f6ad9dc6640c07fecd9df82b1e36001d961c671cf26127152"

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
