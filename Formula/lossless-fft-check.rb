class LosslessFftCheck < Formula
  desc "Audit lossless/Hi-Res audio & 24-bit padding via 16K FFT + PNG spectrograms"
  homepage "https://github.com/kewellxing/lossless-fft-check"
  url "https://github.com/kewellxing/lossless-fft-check/releases/download/v2.0.0/lossless-fft-check-2.0.0-macos-universal.tar.gz"
  version "2.0.0"
  sha256 "3139326f8df164c8d03f4d39b6048466c68336150d50803b0051dfe5c1ceee2e"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "lossless-fft-check"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lossless-fft-check --version")
  end
end
