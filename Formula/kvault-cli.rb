class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.22.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.1-darwin-amd64.tar.gz"
      sha256 "d569a5c270edb6bd695dab893a29791dcc79f4d802a80379404ec8ee579ceec4"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.1-darwin-arm64.tar.gz"
      sha256 "530a5b3962066fd6a68dd60574f8f57d243fb3413d48f5a42f41834f6d887ab1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.1-linux-amd64.tar.gz"
      sha256 "35052224e80c21558771463d9dee5b175d61811f05104e1628f6990908815911"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.1-linux-arm64.tar.gz"
      sha256 "f44b9348ed6c3e18949510d6eb46c33be3def0a7d3e87cc41d66fe70abd62537"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
