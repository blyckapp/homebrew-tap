cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.39"
  sha256 arm:   "2d4a9dc53c76cbf77ff29861d2bce0cdaa1d54ac7ac7de8282a9a293722ec562",
         intel: "5ab14ac276a365f71f1699f768413b5c573fa2449a9318e4a3175234f7faba0e"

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
