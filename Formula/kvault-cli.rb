class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.3-darwin-amd64.tar.gz"
      sha256 "703f7bab1c10a6a2fb064f54f9125f067bf32880b631382af4f46ea744fbb079"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.3-darwin-arm64.tar.gz"
      sha256 "33d82f805435dd27b4b524b60b7149769fd04197bdd93bb6fc30dc27081dd150"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.3-linux-amd64.tar.gz"
      sha256 "0fc652a97c151660cf9fcba5ffef133c9087ced923007baaf7b84eecdeccfa2a"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.3-linux-arm64.tar.gz"
      sha256 "888d96e3a453659d17ad5f5d508fb9035a7d9d0eba17aee3109a8a88a1adcc03"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
