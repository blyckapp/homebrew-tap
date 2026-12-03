cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.11"
  sha256 arm:   "2016b17b02edc4d3edd76c42a2a648a3865e3327d9e675848ab47abef16a72f6",
         intel: "cebe99cc767c046570e5e7f0c754981949f53f2662d7d4fc7c2d90a56a8e9821"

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
