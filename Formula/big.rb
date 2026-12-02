class Big < Formula
  desc "Manage your big (itsjustbig.com) Instagram DM inbox and automations"
  homepage "https://itsjustbig.com"
  version "4.0.0"

  on_macos do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v4.0.0/big-darwin-arm64.tar.gz"
      sha256 "9c141df7659a3050a43c5fdb1e64df7aa11813f81a6e20f6861ea9090e28e7e4"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v4.0.0/big-darwin-x64.tar.gz"
      sha256 "42ff97ee33f70eb2975401ef8ed4e247b154466fe1e8e1cc4ddf3ec33831abae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v4.0.0/big-linux-arm64.tar.gz"
      sha256 "fe22fdcf7ce94d716936a9736770d2cdcfeb63a7e8f94bd46d6be6247991173c"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v4.0.0/big-linux-x64.tar.gz"
      sha256 "f9a067833ebaeafe6fd8e95e66a5ad51b8dff757a96088e8437334dcda6d684f"
    end
  end

  def install
    bin.install "big"
  end

  test do
    assert_match "big", shell_output("#{bin}/big --help")
  end
end
