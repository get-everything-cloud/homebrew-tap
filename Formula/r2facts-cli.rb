class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.4"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.4-darwin-amd64.tar.gz"
      sha256 "25bc48d85a61a6382e61c4d86b7d5b6e37187e3ac57b018e33d54bc1abbffdc3"
    else
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.4-darwin-arm64.tar.gz"
      sha256 "5f419e3fb4cf0b73b36f2550a00758afd1e027bfb27a0bb88bfeb6adf8a57f75"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.4-linux-amd64.tar.gz"
      sha256 "a2c1f6aa10cc9b991e82494987858683d3e319b4199f0f44a7a2b0c9b55f953c"
    else
      url "https://get.hsuk.io/r2facts/cli/r2facts-cli-0.8.4-linux-arm64.tar.gz"
      sha256 "f2dc1779a9da10aad65c3c5cbe71235bb42fcf58338031205f2eb46f937852c7"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
