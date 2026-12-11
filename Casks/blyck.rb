cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.24"
  sha256 arm:   "0381dc7dc76b4dfac55d2c3ed90a10cbd7a5e13b490c2df65d6bd8b048d9fd22",
         intel: "9fe7eceb7de061517a5270fd3d9200af8dbe05c0246a04b1c35f33c5e3718390"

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
