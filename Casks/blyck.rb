cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.2.2"
  sha256 arm:   "38075802edd6c09e5c893fe1ad64bcc470c39ed5304e1bbf7dfba611b7b7155d",
         intel: "1eb8961d608c22a437e6f8d993c672b1a72fe222d518749deb158d941ccbd1e2"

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
