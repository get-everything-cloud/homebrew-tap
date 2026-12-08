class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.0-darwin-amd64.tar.gz"
      sha256 "6e114274d3bf14e3b24bbadf4f35342caddb494d7f21c79acac079935252e4ea"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.0-darwin-arm64.tar.gz"
      sha256 "6ccf2b13a8e0baa1f6206c19ce8afdd873d166ce57c05a28228aee6b62860862"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.0-linux-amd64.tar.gz"
      sha256 "81479109a1d33c45c1e3b3f79a1e237039ba3570947ceec77057dd90b07d76cd"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.0-linux-arm64.tar.gz"
      sha256 "9128864d6da4be111b5aa8bbe1bfadaa19f9150528664fbc4c9d2b69e4478380"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
