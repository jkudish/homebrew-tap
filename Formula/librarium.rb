# candidate-sha: f4e2d457c13fa15ed7f900325695815cffeef814
# candidate-fingerprint: sha256:1a491ff254e567881b616b3538623dc9a58c5b64f64250e333f9c5e487b461eb
class Librarium < Formula
  desc "Evidence-aware multi-provider research"
  homepage "https://librarium.si"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jkudish/librarium/releases/download/v2.1.0/librarium-macos-arm64"
      sha256 "fd72bffeb0c86d5a6a30943f0f6f8c620dd70049405dca225e62767870b300c5"
    else
      url "https://github.com/jkudish/librarium/releases/download/v2.1.0/librarium-macos-x64"
      sha256 "10139345d221a66af00ffea1864fbc58cd7440dd074c8175f3ee27ec31962f9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jkudish/librarium/releases/download/v2.1.0/librarium-linux-arm64"
      sha256 "a8e9b9f5873232b985e267c8b3153db2fb66ac78951d110bf7fce8f51efa36d4"
    else
      url "https://github.com/jkudish/librarium/releases/download/v2.1.0/librarium-linux-x64"
      sha256 "0587069c27b7c76586871a8d8a63848aff04e507a123a09246e08a0c561822d9"
    end
  end

  def install
    bin.install Dir["librarium-*"].first => "librarium"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/librarium --version")
  end
end
