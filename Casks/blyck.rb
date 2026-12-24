cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.48"
  sha256 arm:   "c54ddfa5982a86020333a1f0e98c21a11202409a98ab5f0c999f6bec7db7f83d",
         intel: "d797af06aa591574b7986d30d459dc8304c2dbdc2599c28dac25cf11cb1156c0"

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
