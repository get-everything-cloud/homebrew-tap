class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.20.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.0-darwin-amd64.tar.gz"
      sha256 "92ef55d49b8d0ee98a388f0d94f589b35da46a6050a2458b403226f827d2146c"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.0-darwin-arm64.tar.gz"
      sha256 "51502b426e92d853fc0a065c57f716bcfcea7f5a6a561ad3ec41afe30a7b41cb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.0-linux-amd64.tar.gz"
      sha256 "f12ee199a37bd896e5a9b037a5346da68ee6ad7013e4f605163bde1e49334eeb"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.0-linux-arm64.tar.gz"
      sha256 "4ecf049683f07c7c503160a67dd758f3ce764645d7e2b0087617b5e284fdc445"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
