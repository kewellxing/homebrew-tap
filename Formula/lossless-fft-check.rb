class LosslessFftCheck < Formula
  desc "Audit lossless audio files for lossy transcodes via 16K Blackman-Harris FFT"
  homepage "https://github.com/kewellxing/lossless-fft-check"
  url "https://github.com/kewellxing/lossless-fft-check/releases/download/v1.0.0/lossless-fft-check-1.0.0-macos-universal.tar.gz"
  version "1.0.0"
  sha256 "460d749ff847199f47a0eb5a365a6d2892bd559c3bf4b966fbcf69d2c53d964a"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "lossless-fft-check"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lossless-fft-check --help")
  end
end
