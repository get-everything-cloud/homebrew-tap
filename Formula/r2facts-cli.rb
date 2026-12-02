class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.7.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.1-darwin-amd64.tar.gz"
      sha256 "6259cf48e185a72842b5dc8abd534b278705dd7297e25830539b9608b237957d"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.1-darwin-arm64.tar.gz"
      sha256 "49f8818d3a26d21219f4cbfea66487fa1c397393942264913e76eda5567698e3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.1-linux-amd64.tar.gz"
      sha256 "92bdde460a02922c6e6464e83fb0f374c192fa72a8780cf44ab1a9c3da5b98ad"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.1-linux-arm64.tar.gz"
      sha256 "5b7b4dcd08ad90cd3361532da26cd90a6f4c58df9962e25cef32cf844215b055"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
