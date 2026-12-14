cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.33"
  sha256 arm:   "2ca05f6c3f407d05511d6a8e67beb95e64e7e61111ffc4c175b996f2df695c10",
         intel: "c7c691366ce4328984fd985b097d6063ff4423c3a11abd79db611ba8ce3dfcd1"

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
