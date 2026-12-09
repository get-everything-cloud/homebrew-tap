class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.3"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.3-darwin-amd64.tar.gz"
      sha256 "4e60fe1dee37301544a757d9c69ecfd657c7754e8fa79fd31cfb697a487c5107"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.3-darwin-arm64.tar.gz"
      sha256 "764093226c4f0aeb008ead9e48319fb455bc73db285f18cbbfe7a37a78bb7b7d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.3-linux-amd64.tar.gz"
      sha256 "336343d3c3c1cc520c04d54dcc62aa58c4a74a7dc49bce242eb6a8499f69af8b"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.3-linux-arm64.tar.gz"
      sha256 "7e73e52f83c14bd52900071665922f1f2194ec41597a0ccf51f4233549c61a1b"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
