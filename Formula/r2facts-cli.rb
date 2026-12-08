class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.2-darwin-amd64.tar.gz"
      sha256 "eecd8a9dec543e230f2bc403ab76f686be07ccf5ec6fd6953d5d074f8b88b89a"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.2-darwin-arm64.tar.gz"
      sha256 "d36b714ca0d4ed8b132bc086c245e496e82071562ae81bdffc19c0250f43570a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.2-linux-amd64.tar.gz"
      sha256 "61a38e0fd9164659b40a0b181ca0de59716db9ea63ace0bd869699c38290815d"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.2-linux-arm64.tar.gz"
      sha256 "0c0f630f2c349ff75c1209a25b1a5052a2aca9bc44ce2f7b5f468360697b79e5"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
