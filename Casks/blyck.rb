cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.16"
  sha256 arm:   "d26e886a490d4e638bdac85722fef7e5c01af0df49f26c8a323a471e45de9e4f",
         intel: "9948b836c7e0c48c275e3368a22914f30038b88905156744dc868ad47fd0e0c6"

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
