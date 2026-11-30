class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.17.0-darwin-amd64.tar.gz"
      sha256 "e364742a90d39287b0a406326d6d0fd2d1e9a927f7ee59db580069325c965365"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.17.0-darwin-arm64.tar.gz"
      sha256 "cfdd9effb495999c5d1ca40fdd7e17fa171a65e7690505001dfaab0f0f2b97bb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.17.0-linux-amd64.tar.gz"
      sha256 "0c2469a755b90f88dba6376c2bf804f64787053a68deef97eebae3b8f84233c1"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.17.0-linux-arm64.tar.gz"
      sha256 "a664de33416ce7ece5e571065dfb115f5674543da959015545153a2d40da537a"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
