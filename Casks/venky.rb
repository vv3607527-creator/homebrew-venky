cask "venky" do
  arch arm: "arm64", intel: "x64"

  version "0.3.53"
  # Replaced with per-arch SHA-256 digests by .github/workflows/update.yml once the first release publishes.
  sha256 :no_check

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
