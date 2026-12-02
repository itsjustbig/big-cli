class Big < Formula
  desc "Manage your big (itsjustbig.com) Instagram DM inbox and automations"
  homepage "https://itsjustbig.com"
  version "3.1.0"

  on_macos do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.1.0/big-darwin-arm64.tar.gz"
      sha256 "4e8a36a70e599774a0424a346ba7890c94b9f0745a6d605113a53c8bc2b49efe"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.1.0/big-darwin-x64.tar.gz"
      sha256 "0c342f9ab0b23f315bbb4f20c4a6a947ba53b3ce41542c95b798bb663d4eca77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.1.0/big-linux-arm64.tar.gz"
      sha256 "18c1bb9c4d36c2a433ed10a1e898d9ce734a3ced64ea9afff1d43a39ac6190ca"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v3.1.0/big-linux-x64.tar.gz"
      sha256 "c1cb1f182a7470f1cab928f49aa6984be934e3d5f8dcf65dad35c87a37b51809"
    end
  end

  def install
    bin.install "big"
  end

  test do
    assert_match "big", shell_output("#{bin}/big --help")
  end
end
