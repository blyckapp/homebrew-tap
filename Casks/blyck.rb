cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.36"
  sha256 arm:   "ed6c07cceb6783b2049adb4b6509bcf7ad782dec68707a07d39aabdc352d86ff",
         intel: "cef1d9eb283c2e225028976df22d1b39ffc88d55450dbe08eebf93872ce3c769"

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
