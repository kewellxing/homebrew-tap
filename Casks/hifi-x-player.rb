cask "hifi-x-player" do
  version "1.2.3"
  sha256 "1036ba73f469b9d65942c394fa3b237b71a7ddd2655af384bd679e437c82ff27"

  url "https://github.com/kewellxing/hifi-x-player/releases/download/v#{version}/HiFiXPlayer-#{version}-universal.dmg",
      verified: "github.com/kewellxing/hifi-x-player/"
  name "HIFI X Player"
  desc "Verifiable bit-perfect local Hi-Fi music player with Core Audio Hog Mode"
  homepage "https://www.hifixplayer.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
