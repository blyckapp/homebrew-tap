cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.27"
  sha256 arm:   "07138b5b14201b2072131ac8d66a3dc00f677a272e0aa62765d434108aca1c9c",
         intel: "e294da8069f95758dec7e06f73b75a1cdaae60e03470c37e37f53319c691d6a5"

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
