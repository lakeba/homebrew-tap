cask "crossbay" do
  version "1.4.0"
  sha256 "f79993e4c905a8a6492600e0d3fc259fbe303ac381ca1a0d43288fae59b71aed"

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
