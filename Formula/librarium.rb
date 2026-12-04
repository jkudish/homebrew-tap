# candidate-sha: b90604af7e044bdd539686d959486dd163317b2a
# candidate-fingerprint: sha256:e12aa35c73df4688297eff3cf835aa2b4f9cf5eb125c4a51068e5d870e671a1a
class Librarium < Formula
  desc "Evidence-aware multi-provider research"
  homepage "https://librarium.si"
  version "2.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jkudish/librarium/releases/download/v2.1.1/librarium-macos-arm64"
      sha256 "cd6eef9b216c819434add1f93b769cebf590065ec6065d21edc967a36bb3a229"
    else
      url "https://github.com/jkudish/librarium/releases/download/v2.1.1/librarium-macos-x64"
      sha256 "acf0ad1b44c2dd347d2eb3375f96e835e6afaee93d2866e623c9f2ced3080453"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jkudish/librarium/releases/download/v2.1.1/librarium-linux-arm64"
      sha256 "652ef0bcd0b132bce39e2baec3141d6cad1b993c7efd9956f3f3d81783cf0553"
    else
      url "https://github.com/jkudish/librarium/releases/download/v2.1.1/librarium-linux-x64"
      sha256 "01dde20cda23936becbfe38edd85309e507ac1a2fc61103dc0260c430de3e7af"
    end
  end

  def install
    bin.install Dir["librarium-*"].first => "librarium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/librarium --version")
  end
end
