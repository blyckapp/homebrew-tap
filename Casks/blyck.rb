cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.34"
  sha256 arm:   "a203c72eff2236698103f451e2e3226d6139497b0b3a35f77caeecc32312ea56",
         intel: "cc205aff01d86b360df366f4ab52f9b28638f66672b7ca44e4565cb1bf8ad046"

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
