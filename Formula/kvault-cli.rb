class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.21.5"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.5-darwin-amd64.tar.gz"
      sha256 "57d7bcef055b66d3e44b5de4bf5dd678e6ac5a866e2256ad6724ee74e0f3380b"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.5-darwin-arm64.tar.gz"
      sha256 "8d7413f35930ce19e97c78f9bede8a2b45b3db9ab5a80e3da8f9526984831683"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.5-linux-amd64.tar.gz"
      sha256 "44debf4616fd0a354be82c76853fbb18fe9fd0e4b4bc6a0ca3d7f80b3d933c06"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.21.5-linux-arm64.tar.gz"
      sha256 "a44e0c934eb1db94879d6ae1ef0b2a83fc76028c293e4a253f4a1d30019fd9a5"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
