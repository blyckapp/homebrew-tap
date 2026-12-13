cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.29"
  sha256 arm:   "3ae4af0e54d0b1a75d36ebb88078699b83c8b66b5f892a3303e803cbb093a003",
         intel: "da0cd1d5335d5c2b701aea7061e3b7f3dbc7d620dd3c009a8381b6475f0afba6"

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
