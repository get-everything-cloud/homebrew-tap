class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.1-darwin-amd64.tar.gz"
      sha256 "62fdd5f06b90491f2f59e41fe0e4c9b8120a377b803879dd62ad98fe0e287dc5"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.1-darwin-arm64.tar.gz"
      sha256 "6a48ddc0f278e9878faf93e7f42c14536c88fdf721327d148f6cdc2073c635d2"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.1-linux-amd64.tar.gz"
      sha256 "8d6a2530de751995f68e454368c93a99d5d31d7064a061ac91585f9d1eed8b54"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.1-linux-arm64.tar.gz"
      sha256 "738c0e77e9c317a9860f5ac326e1e38887fe49050cc83814de6a98a327cc6086"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
