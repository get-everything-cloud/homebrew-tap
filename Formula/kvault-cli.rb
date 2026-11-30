class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.19.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.19.0-darwin-amd64.tar.gz"
      sha256 "79cb14494e71b24b7a1705bb661435ab4589fe3ba50f03bbb89181dc8df22608"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.19.0-darwin-arm64.tar.gz"
      sha256 "beb5eb7a7c98d55ad6deacf17af624aaac0ef1c199d83db6e267a611b8538c57"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.19.0-linux-amd64.tar.gz"
      sha256 "6c42b89732c7391ad921322e94c7c68486b88c7a1ddd9b7a22198b70a59634d9"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.19.0-linux-arm64.tar.gz"
      sha256 "4575bd5418eb7da11f79d3b24a838ae2041cff6d330512a352a13f9c72854ff3"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
