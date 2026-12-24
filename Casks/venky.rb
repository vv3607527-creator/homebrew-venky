cask "venky" do
  arch arm: "arm64", intel: "x64"

  version "0.3.53"
  sha256 arm:   "21cb26fd006dc2f787148aef22b10b602c9b32500ec028f24c438397d6e33979",
         intel: "3055fa2e65844cd8ea090efcbf8e095c4db40ba62e31f68e578753b99b5bd68c"

  url "https://github.com/vv3607527-creator/venky-code/releases/download/v#{version}/VENKY-macOS-#{arch}.dmg"
  name "VENKY Code"
  desc "Lightweight coding agent workspace"
  homepage "https://github.com/vv3607527-creator/venky-code"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "VENKY Code.app"

  zap trash: [
    "~/Library/Application Support/ai.venky.desktop",
    "~/Library/Caches/ai.venky.desktop",
    "~/Library/HTTPStorages/ai.venky.desktop",
    "~/Library/Logs/ai.venky.desktop",
    "~/Library/Preferences/ai.venky.desktop.plist",
    "~/Library/Saved Application State/ai.venky.desktop.savedState",
    "~/Library/WebKit/ai.venky.desktop",
  ]

  caveats <<~EOS
    Preview builds may be ad-hoc signed rather than notarized with an Apple Developer ID.
    If macOS blocks the first launch, open System Settings -> Privacy & Security and click "Open Anyway".
  EOS
end
