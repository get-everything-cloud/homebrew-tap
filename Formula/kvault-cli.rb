class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.2-darwin-amd64.tar.gz"
      sha256 "93d66ef7a9f0c297272bd50792e308d017e095e379b7db7692e3e68303d75222"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.2-darwin-arm64.tar.gz"
      sha256 "336355d40a31d2702569195a3844bcfcd8fed5784590260db298156f515f137e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.2-linux-amd64.tar.gz"
      sha256 "5813f2f474c51f64a2992d0129aa15747cf9f52a9a866a1889a5c742978f62cc"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.2-linux-arm64.tar.gz"
      sha256 "4acc735055f5c9f178d495678c0cf7de5d682e148872d0ef6a41685fa09afb7a"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
