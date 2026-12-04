cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.14"
  sha256 arm:   "e2366da3ee435654fa141a23cd03c5e70be0c439ff85f5298826a61ccfd3a0c5",
         intel: "d6abbbce7a5807bbbba004b868f830c16ca88e93a3c20533bf194258efae5a09"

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
