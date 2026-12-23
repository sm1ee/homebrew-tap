cask "poolbar" do
  version "0.7.11"
  sha256 "4e12d6512ecfc51720831fd3dc46b4b18e6976674e7ff1125ecbc32ee37689de"

  url "https://github.com/sm1ee/PoolBar/releases/download/v#{version}/PoolBar-#{version}.dmg"
  name "PoolBar"
  desc "Menu bar app and CLI for AI subscription quotas and account pools"
  homepage "https://github.com/sm1ee/PoolBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself from GitHub Releases.
  auto_updates true
  depends_on macos: :ventura

  app "PoolBar.app"
  binary "#{appdir}/PoolBar.app/Contents/Resources/poolbar"

  zap trash: [
    "~/Library/Application Support/PoolBar",
    "~/Library/Preferences/io.smlee.poolbar.plist",
  ]

  caveats <<~EOS
    PoolBar is ad-hoc signed, not notarized. On first launch macOS may block it:
    open System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
