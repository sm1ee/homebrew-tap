cask "poolbar" do
  version "0.4.0"
  sha256 "1b14c521380cfd873bfe29a0472542ea38e68c5efd243f8626653bc4295b909d"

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
