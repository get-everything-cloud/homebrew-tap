class R2factsCli < Formula
  desc "Build, package, sign and publish releases to an R2Facts instance"
  homepage "https://everything.cloud"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.5.0-darwin-amd64.tar.gz"
      sha256 "635c9b29a78f666e72b5190d60fa6915c486b71ec4fb15c8485c17a76b646028"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.5.0-darwin-arm64.tar.gz"
      sha256 "10fcbd2e579c72f3bc70690bd3964831f8505e969fdd3b2775bd150b737b9991"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.5.0-linux-amd64.tar.gz"
      sha256 "f1b06c0ceb95234f497ce7b31e84e1aabdd1e8ae97b8a4c271e857f1ddfa4d47"
    else
      url "https://get.everything.cloud/r2facts/cli/r2facts-cli-0.5.0-linux-arm64.tar.gz"
      sha256 "4783decd02c788cdd82f0cfb2ab3fa083f4145c8653e530cabb6602a312107ba"
    end
  end

  def install
    bin.install "r2facts"
  end

  test do
    system "#{bin}/r2facts", "version"
  end
end
