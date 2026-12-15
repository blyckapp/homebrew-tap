cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.37"
  sha256 arm:   "aebe5fc433f64c964cd70a000727f2db173bda945a41f228368465536e288124",
         intel: "2a4f652d0e1147a3cac24a095e496e7d10695bddfd706a07839e414ffdd09b65"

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
