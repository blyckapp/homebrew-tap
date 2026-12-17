cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.43"
  sha256 arm:   "ee4f3ea64e63ae83e72bbb83c501fdf4ea9dd7fd2a5a4c876a41b3350c1bbd82",
         intel: "8a9335b63563e74c2a1e98fd2390271d446d4424c0b3d0c6c9b9eb2798224ff2"

  url "https://update.blyck.dev/Blyck-#{version}-#{arch}.dmg"
  name "Blyck"
  desc "AI workbench for terminal, editor, databases, SSH and remote desktops"
  homepage "https://blyck.dev/"

  livecheck do
    url "https://update.blyck.dev/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Blyck.app"

  zap trash: [
    "~/Library/Application Support/Blyck",
    "~/Library/Caches/com.blyck.app",
    "~/Library/Caches/com.blyck.app.ShipIt",
    "~/Library/Logs/Blyck",
    "~/Library/Preferences/com.blyck.app.plist",
    "~/Library/Saved Application State/com.blyck.app.savedState",
  ]
end
