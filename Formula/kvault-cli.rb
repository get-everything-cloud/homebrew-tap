class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.4"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.4-darwin-amd64.tar.gz"
      sha256 "e279db9eae47a73be6e331fb68a5b7d02395e3379a4a6b9f7aad0e649d1c6d98"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.4-darwin-arm64.tar.gz"
      sha256 "6874f090975416926817d6d2b981518c203cc41ef16354f76142eab058f6050b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.4-linux-amd64.tar.gz"
      sha256 "b9a14d11db9503b0ff03424ffee4d70cd2d77744bc93c38ed9aa40ed47708999"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.4-linux-arm64.tar.gz"
      sha256 "c0c7738f711aad37339cc5e4f1ca95e395f243f9c347523f59fcd765f9fd8141"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
