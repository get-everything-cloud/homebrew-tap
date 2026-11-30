class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.16.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.16.0-darwin-amd64.tar.gz"
      sha256 "67125470cf9b1c4a44549f0f21e8cb4c1503f41be901a2861dcae9084da4d6cc"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.16.0-darwin-arm64.tar.gz"
      sha256 "4f6f009e6d4a1b53e662a756728c0ab9e989506ff5a0ee70906f348debe97dab"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.16.0-linux-amd64.tar.gz"
      sha256 "3fe52e217496a292c4263c7dc9d64d4abbf2a4e6281763b2c09d0f530b196a04"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.16.0-linux-arm64.tar.gz"
      sha256 "ce3687f29f42ae6ed981317bcd96399633b2b0e9e8a57e91acb1e3fe676a4fc5"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
