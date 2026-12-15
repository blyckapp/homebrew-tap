cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.35"
  sha256 arm:   "6b6473dfa12a62b7f3e7c4d933acded103ecaa8f21ed6399ddbce5c782b84bc3",
         intel: "9d7250af40881b95acf6e78be7cb0036930af56a49709992b86dc722cf9b62a3"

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
