class KvaultCli < Formula
  desc "KVault command-line client"
  homepage "https://everything.cloud"
  version "0.18.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.2-darwin-amd64.tar.gz"
      sha256 "d0d169aa6ca78095cf910e54a881dab3091c69b4720ae570ea5b9e028ea14330"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.2-darwin-arm64.tar.gz"
      sha256 "e26908a57fdcf97c53f7a22254853e2ec2a477deee5e190edf84bf4fde5b4a77"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.2-linux-amd64.tar.gz"
      sha256 "0f15897c8b452fb1a92706b8eb0591f63fe9560cf651137017ed7a400286ead7"
    else
      url "https://get.everything.cloud/kvault/cli/kvault-cli-0.18.2-linux-arm64.tar.gz"
      sha256 "b4dc42231725bbe776078daf5d66093f5241df807c2a82449acaa814139c27fb"
    end
  end

  def install
    bin.install "kvault"
  end

  test do
    system "#{bin}/kvault", "version"
  end
end
