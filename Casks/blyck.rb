cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.42"
  sha256 arm:   "adad7084f337ba568b5cb5f35f6a29581845cf2c268a8ace84fb2fa83002f38c",
         intel: "a66d3d97c7a48a6d8f92061d2f6f890e0ad3fe06d7488eac7f955f374c3a2522"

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
