class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.0-darwin-amd64.tar.gz"
      sha256 "0a94fc05be50a2941456cf8cf931b4ec98aa806932ef1e4e37d46d076fc32b6b"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.0-darwin-arm64.tar.gz"
      sha256 "10b755b17baee0fc41b6c55d7a64b674e73de7730f60bba9a049af1fe046bfe4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.0-linux-amd64.tar.gz"
      sha256 "b590ebaff5f9585b5050e374b794414779b4caba9580cd10a6a944fdde69d379"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.0-linux-arm64.tar.gz"
      sha256 "9fd081d716fa7871c8ae45983e789aba4382edccd1323bc2b4e8e480d870805a"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
