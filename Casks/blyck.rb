cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.12"
  sha256 arm:   "917015d5846c71ecf32f7bbc71c5ba82ad91325614ae222cfe48352ad1908ea1",
         intel: "f163ddcf47e71c31ff3e2f33870fe99574cdbc5774355395b93c5db1444d75c4"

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
