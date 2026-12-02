cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.10"
  sha256 arm:   "713ea249626ab8beaedb01080b3497f965c9b2eb89351a4d6f8682f2fb1c859a",
         intel: "c10a3a213ac1c59165c95f3fe789c26e527a555557c05e2a49d1bb1ccc81c263"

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
