cask "poolbar" do
  version "0.5.2"
  sha256 "4b3786393274e959249734b3ea21d38805793d20de4476cfe5c6699ec48e3989"

  url "https://github.com/sm1ee/PoolBar/releases/download/v#{version}/PoolBar-#{version}.dmg"
  name "PoolBar"
  desc "Unified macOS menu bar app for AI subscription quotas across Direct OAuth, EasyCLIProxyAPI, and codex-lb"
  homepage "https://github.com/sm1ee/PoolBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself from GitHub Releases.
  auto_updates true
  depends_on macos: :ventura

  app "PoolBar.app"

  zap trash: "~/Library/Preferences/io.smlee.poolbar.plist"

  caveats <<~EOS
    PoolBar is ad-hoc signed, not notarized. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
