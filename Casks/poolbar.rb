cask "poolbar" do
  version "0.6.2"
  sha256 "07ef9193a28762fb698784534222deae8de7247942dd2b410a954ae1ced9917c"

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

  zap trash: [
    "~/Library/Application Support/PoolBar",
    "~/Library/Preferences/io.smlee.poolbar.plist",
  ]

  caveats <<~EOS
    PoolBar is ad-hoc signed, not notarized. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
