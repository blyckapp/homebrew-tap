cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.28"
  sha256 arm:   "70ba286c58648cf5d839586402b9cd77ab7b404bd54278d1eaeda457eb499692",
         intel: "98c65ee1b862cb9c374e89e0653ebb5e716f1cf921220336df41071d6aa4a30e"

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
