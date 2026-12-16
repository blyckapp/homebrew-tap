cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.41"
  sha256 arm:   "137c6cef6215f0f994b499b2cc263f8e5a16a13602bfdacef150e6aa78e369e3",
         intel: "53afa7b59f5f4078b1154361135a4f92bfc157236df1296ec503523f67d5717e"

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
