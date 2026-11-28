class MacDacProbe < Formula
  desc "Inspect USB DAC sample rates, physical PCM, DoP v1.1, and Core Audio Hog Mode"
  homepage "https://github.com/kewellxing/mac-dac-probe"
  url "https://github.com/kewellxing/mac-dac-probe/releases/download/v1.0.0/mac-dac-probe-1.0.0-macos-universal.tar.gz"
  version "1.0.0"
  sha256 "4caff77c7f408fcd6d5c81eb500e4066f93329729e65e865df72c4fd0c36330b"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "mac-dac-probe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-dac-probe --version")
  end
end
