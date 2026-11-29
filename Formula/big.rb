class Big < Formula
  desc "Manage your big (itsjustbig.com) Instagram DM inbox and automations"
  homepage "https://itsjustbig.com"
  version "2.12.0"

  on_macos do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v2.12.0/big-darwin-arm64.tar.gz"
      sha256 "5e0a06916e332e6d78480fa082100c7d0d60c15c4895d855a103f593a1e609cc"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v2.12.0/big-darwin-x64.tar.gz"
      sha256 "5328698cc04b587a89eff4fb98ede245ee10e53c297a3ca2c47c95b6ee9cba3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v2.12.0/big-linux-arm64.tar.gz"
      sha256 "7ae2700fe51fcbf1f91059fe9d1a66f097ca52f885ca26cdedcc7658ddd3b394"
    end
    on_intel do
      url "https://github.com/D-C-Collectibles/homebrew-big/releases/download/cli-v2.12.0/big-linux-x64.tar.gz"
      sha256 "b4f60bc986d7e90f19e0886020494bc492e0cafdc216115859bb1bf9c780835a"
    end
  end

  def install
    bin.install "big"
  end

  test do
    assert_match "big", shell_output("#{bin}/big --help")
  end
end
