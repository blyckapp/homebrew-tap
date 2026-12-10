cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.22"
  sha256 arm:   "a7b8570da0df116b4708092fb9672e7d6d52bd00f138fe0d0debc4a01ffd3b8a",
         intel: "6edf4534fb3f049b801e001c2794faf5cd4d972aa61b7ec67dba57742f6315de"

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
