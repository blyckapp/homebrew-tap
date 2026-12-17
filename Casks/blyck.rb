cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.44"
  sha256 arm:   "aa0b1d4d8221444ea16ba51fd51606b33121a0cea47df4362f8d69dc6b636326",
         intel: "98a95dd08bc65b9a02ae63b8320988d2deff455dd4e513d3307b74bf08e41149"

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
