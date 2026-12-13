cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.31"
  sha256 arm:   "d1f7f1a3adb8b190b7b00f3a7a2217d1575c44c23b80f2899b921b110e35a1ae",
         intel: "95e0cbeee70363d947aca5763634703f613711900ae00ded45d22d3f3c16dcf5"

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
