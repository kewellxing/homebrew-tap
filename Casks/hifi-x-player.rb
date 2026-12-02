cask "hifi-x-player" do
  version "1.2.4"
  sha256 "ecaa67d05abe5bdbd3fd6c24b3883ad079c6a59271564f5e909941e27a9eb285"

  url "https://github.com/kewellxing/hifi-x-player/releases/download/v#{version}/HiFiXPlayer-#{version}-universal.dmg"
  name "HIFI X Player"
  desc "Verifiable bit-perfect local Hi-Fi music player with Core Audio Hog Mode"
  homepage "https://www.hifixplayer.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "HIFI X Player.app"

  zap trash: [
    "~/Library/Application Support/HIFI X Player",
    "~/Library/Caches/com.mackewell.hifiplayer",
    "~/Library/Preferences/com.mackewell.hifiplayer.plist",
  ]

  caveats <<~EOS
    Early-access builds of #{token} are not yet Apple Developer ID notarized.
    On first launch, if macOS Gatekeeper blocks the app, open:
      System Settings -> Privacy & Security -> Open Anyway
  EOS
end
