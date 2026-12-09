class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.22.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.2-darwin-amd64.tar.gz"
      sha256 "738445c18c4c04c5e862ff0e67b5e17c5f1ded16a2e9ae57840ea4bad9f43525"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.2-darwin-arm64.tar.gz"
      sha256 "b2dcb95439c942bd106415a00810704cbefc5c2bfed13d41285d45d099b5bf7c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.2-linux-amd64.tar.gz"
      sha256 "71f56f51026e0db3a19c4f453990dae9d7f6dbe9607bfa03a650116f543618e8"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.22.2-linux-arm64.tar.gz"
      sha256 "8814002c22251eec2411303163e6708d4992e85a2456797a37ba4a714dbf79f5"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
