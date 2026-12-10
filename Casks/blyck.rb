cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.23"
  sha256 arm:   "6bf52973c23d8d0b3e8c3c6d845e3b2b1c1b41e0d891fb82f0975ae8c5e61fd0",
         intel: "a70abb3889c365c2c8a4693911022b339b4a6409d79b0860c7121d59fd782fa5"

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
