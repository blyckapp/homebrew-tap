cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.21"
  sha256 arm:   "ebea06a1860cc1af455f798ae1e1a3c96b531b172bd2429f3ae8273ef65ec1ff",
         intel: "1e3f3de3d5d57bd0682df0c36080960f6d29e5eb37d1ba6cea9d90e2e15c30c4"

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
