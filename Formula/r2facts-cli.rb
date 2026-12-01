class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.4.0-darwin-amd64.tar.gz"
      sha256 "9196e2319585a5705c1ee3a24bde147ea11377672268978e7f47316126b9e991"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.4.0-darwin-arm64.tar.gz"
      sha256 "a9c68b368b14f72cea8c2984f12778a50f895bd678070ded522a4311c3f19716"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.4.0-linux-amd64.tar.gz"
      sha256 "f0c7a634f1de41bedba58a69c5295074f41f7060e4c863fd6dbe407b89574abe"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.4.0-linux-arm64.tar.gz"
      sha256 "a533aa5b45b3b6ebc2aa4ca098605debf488a12cbc159d5125fc7ab28c587e2e"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
