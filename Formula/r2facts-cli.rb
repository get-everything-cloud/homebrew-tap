class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.8.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.1-darwin-amd64.tar.gz"
      sha256 "02e60d047eaf0f2ed3d2e2efe541c782ad10602473352b9127aad7289ac0f53e"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.1-darwin-arm64.tar.gz"
      sha256 "8ea7f86d1f79888726089b4a3eeb03e3b8fb4f10c772ebe586d65e41728fb2bf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.1-linux-amd64.tar.gz"
      sha256 "c49cc813a4f708a575c0ebfdf280d6755898cbc465ba3679c443473681d6c69e"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.8.1-linux-arm64.tar.gz"
      sha256 "16f1aed4d9f133f8c97abb48ed981b53db337ccd87f25941e690561cd2944a34"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
