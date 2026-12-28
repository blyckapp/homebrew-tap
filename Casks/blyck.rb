cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "91e7ff2f699c887f8a9d72f8ff07677b27fe8409ff439c8a75e26506d6dc1eec",
         intel: "ba3cd49ef1fbce7a7d93978bd6f4f86ca6402982d0ed408bf5d516016aaf09a4"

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
