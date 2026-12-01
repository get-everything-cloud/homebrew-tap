class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.7.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.0-darwin-amd64.tar.gz"
      sha256 "4c77bd61f80021d2e682e8da48164f201435b12c3bd5b3d5088011f06e775a5f"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.0-darwin-arm64.tar.gz"
      sha256 "ddeee0a1e6748e8cc34afb0a93cb161963b21d8cbd70994c6be710422d2741a3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.0-linux-amd64.tar.gz"
      sha256 "3391794041a8c053654a278787316ab790c535a001b32c2e5cfffdb69fb0816a"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.7.0-linux-arm64.tar.gz"
      sha256 "064b252ff2307bae0020fbb70a583c9b7de9869f450792a13f450d43355ac233"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
