cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.15"
  sha256 arm:   "eed79c25b333016b6fbf4a3679cffcb8788cb875c30ee2b67c084e10486fba52",
         intel: "3cdb8ac3e479568ba0e473b52b252cc224aeb3ca66938d6fac45b0bc223cb1d4"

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
