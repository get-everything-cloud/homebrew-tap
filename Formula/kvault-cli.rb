class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.20.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.1-darwin-amd64.tar.gz"
      sha256 "7098dd3400be0bb11129a6bf0a7ee80b33f00d8bf6deb8ab10b05e976c1b899a"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.1-darwin-arm64.tar.gz"
      sha256 "e525c5bbaea538d3262ae92927550b90a4222b801d429b108e9924144f023d65"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.1-linux-amd64.tar.gz"
      sha256 "f796ec2f759b4e62fd4a4e91133e2dd6a94372c4b95525162ce3e6fac3893ddf"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.20.1-linux-arm64.tar.gz"
      sha256 "e9f3142ba1122ae558e2d8ed07ae6c3f533998771b4e6619e3b83561d6377241"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
