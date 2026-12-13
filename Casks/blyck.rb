cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.30"
  sha256 arm:   "f4b1fa3966ca004891245aa0980932480b1cbad57bc3552fc28d0deb3afe0baa",
         intel: "4b72ee1a93303a6026a7b7b2f675ba62de88abd7dece5b5d2670911b03942902"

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
