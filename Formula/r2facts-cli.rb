class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.6.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.6.0-darwin-amd64.tar.gz"
      sha256 "6b1fc24c317571d2936bf1135d60d21bc251e881109ce89c184c14634f7464a8"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.6.0-darwin-arm64.tar.gz"
      sha256 "9ae8778d69e7f33fd625211de6e031158e7ce20bebc9e5f07e6d5d67c6645215"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.6.0-linux-amd64.tar.gz"
      sha256 "39e1fc24394bf16cbc862c6aa466109ecb0b0e2316ff24716f49f8f3d38b254b"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.6.0-linux-arm64.tar.gz"
      sha256 "a641e1725c45493c945a96ebcb6baca3df17c1b627429314ede492aee3eab03b"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
