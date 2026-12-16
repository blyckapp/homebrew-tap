cask "blyck" do
  arch arm: "arm64", intel: "x64"

  version "1.1.40"
  sha256 arm:   "9813f502b015ae4215bfe81e6e79ae3b19567d72161e14799094065e72e1de70",
         intel: "8714b1e86f3e64a698e0dc2670e075be468d12f3d512efe4ee91d94e5418d17b"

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
