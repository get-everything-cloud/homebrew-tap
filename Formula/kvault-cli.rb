class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.18.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.1-darwin-amd64.tar.gz"
      sha256 "7035a906edd210fdf013fe2cf1f7f49996e16af022cc827ddbd949647a6306b6"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.1-darwin-arm64.tar.gz"
      sha256 "2b3da5cb726581a49c64fcca1e40f0eeab672736282938fff1936cb89f12c958"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.1-linux-amd64.tar.gz"
      sha256 "63d0a953cb9084535e8c4f5be321d2f726b2093534a7315a0a04de5d93cdd28a"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.1-linux-arm64.tar.gz"
      sha256 "6f3997196d8647e3e8d44ff99bf91e5316812059fddbcbcc9ac7015df23fb009"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
