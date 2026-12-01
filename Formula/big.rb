class Big < Formula
  desc "Manage your big (itsjustbig.com) Instagram DM inbox and automations"
  homepage "https://itsjustbig.com"
  version "3.0.0"

  on_macos do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.0.0/big-darwin-arm64.tar.gz"
      sha256 "bbc7462cbccd22a14937b0b161e91c5f406ea1439c618287598f5e7421c5232d"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.0.0/big-darwin-x64.tar.gz"
      sha256 "26e97b1568114102b1c47b2d5f333418d192bbf6dc6831f157afae273729a70d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.0.0/big-linux-arm64.tar.gz"
      sha256 "13fbce2959fe4413fa5a6ee3c30577010d463c18f752a3858ff2e9cee508aa66"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.0.0/big-linux-x64.tar.gz"
      sha256 "8c468ec563f5d1f3977adcd0ebd671c6fbf434109bb50916b5b7d2c6fa09ac85"
    end
  end

  def install
    bin.install "big"
  end

  test do
    assert_match "big", shell_output("#{bin}/big --help")
  end
end
