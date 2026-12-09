class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.22.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.0-darwin-amd64.tar.gz"
      sha256 "64825f4188e97acbc9b1823def838944426ed6b1b23cf3d05a76d0556019b697"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.0-darwin-arm64.tar.gz"
      sha256 "4bee4b6f5d84a4aa73027c7add3efd59793c6874179e9bb683aee772732c3ba4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.0-linux-amd64.tar.gz"
      sha256 "660094e6123fc9bae83476d3600947e57810cd9097aa59e4edb009ef9f56ed8a"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.0-linux-arm64.tar.gz"
      sha256 "7d2fe2bae6d46b2872652f771e24cd3b08f37164ebce4af0f21715828b1dcff1"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
