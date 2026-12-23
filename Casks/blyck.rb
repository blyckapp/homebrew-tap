cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.47"
  sha256 arm:   "b8534e813ce1f35a187f30d1a461ac1db95be2e93b08b698dec1067ab755524f",
         intel: "7936b4265a819e9a1b3b062c8aa224b30b98199e172257bb9088e383a4b0dc7b"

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
