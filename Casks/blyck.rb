cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.2.4"
  sha256 arm:   "7807df9f47f364c9ac88ac975f1c01a15b9b6ae7ebeceb56b8175a7ec49fda62",
         intel: "dd812ddbaffff85e96c7a4024468393f7c6fb0f35a445e7afe330882d802d7c1"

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
