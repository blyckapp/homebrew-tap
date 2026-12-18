cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.46"
  sha256 arm:   "ebe5abe38a27ef2a3e88ff6fe16f73702488d615529fc4dc96ff48ad01c45e29",
         intel: "73f217ca2c62c1943b045192044a371b052f476fea6a831289f06ec6c26b0d50"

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
