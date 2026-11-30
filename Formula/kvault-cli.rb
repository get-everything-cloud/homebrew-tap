class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.18.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.0-darwin-amd64.tar.gz"
      sha256 "29e5475cc4e1e2df51fb112e6b08aeaf2324a35eb2d24d13a5754593a2ead36f"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.0-darwin-arm64.tar.gz"
      sha256 "9fe49a8de78ef743a64e1f9dc6f4b53ce5f1ab60041e9c9d79d3d7871254f15f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.0-linux-amd64.tar.gz"
      sha256 "6ba6fcd73db34c2af4625c271ab5bf4b43d30257ecdfe0383289727d91d1b190"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.0-linux-arm64.tar.gz"
      sha256 "25fd4cd01956f694c4f4103e8e296dbeb2b7de8c437a306a92b869d13194eebc"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
