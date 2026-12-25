cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "f0fb586277cb6c919a63709a7ae00d260f07a6545f0bbd6a79bd8f902ace5bc8",
         intel: "42f745829b490261437319aa00ca91f028f04f4fed55c2b7b8357e19778e34b2"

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
