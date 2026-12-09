class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.5"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.5-darwin-amd64.tar.gz"
      sha256 "9c0759feb2d42f5e7828e9f2c002218c1944fda13114d751392b4ef23cbb2531"
    else
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.5-darwin-arm64.tar.gz"
      sha256 "a2da1072468ce09476b690d82efc722bd79d18dad11270869d3568a26cfcfe50"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.5-linux-amd64.tar.gz"
      sha256 "64fb57cff1aaa7c0466449860c58f06253340aeaea7a7e8180376b5920543472"
    else
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.5-linux-arm64.tar.gz"
      sha256 "c9709a2dd6bf1a3cdc8b91380fad484aa564a6f3faa897d4e9eb7c2b8cf53af3"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
