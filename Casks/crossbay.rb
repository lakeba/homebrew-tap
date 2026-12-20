cask "crossbay" do
  version "1.2.0"
  sha256 "b14bd03faddd7070c412d90bfe3b1366cd36882a49d010d2231254078cf59ae8"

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
