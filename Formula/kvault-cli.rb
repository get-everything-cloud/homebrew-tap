class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.22.4"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/kvault/cli/kvault-cli-0.22.4-darwin-amd64.tar.gz"
      sha256 "715cf1a951e137204eb2bdd01e849e0467731eb19e9c8f4afabddc5b6c4c92bf"
    else
      url "https://get.hsuk.io/kvault/cli/kvault-cli-0.22.4-darwin-arm64.tar.gz"
      sha256 "b3cb34a2a9fd23cce63864695b16da10338a22bb96304cb0f9447d8759b4f88b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/kvault/cli/kvault-cli-0.22.4-linux-amd64.tar.gz"
      sha256 "afa9355e153d4bfcf260072531697c652c866ca81fa8d8fa5a57b9cdfb4a24ad"
    else
      url "https://get.hsuk.io/kvault/cli/kvault-cli-0.22.4-linux-arm64.tar.gz"
      sha256 "a41918c308bd0b9cfe0c076801d754b31c1e57792a942b89942c928e4a534e9a"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
