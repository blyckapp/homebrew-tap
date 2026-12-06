cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.19"
  sha256 arm:   "95f70e3b629bf2fb82737e3c32f266d047c7f3bdf0a7dc78a4f4f15f3c600a87",
         intel: "283a24e2c696ede9dc4ea052752e34f9db75741225b6eea35358d562f213081c"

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
