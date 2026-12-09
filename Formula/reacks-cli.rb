class ReacksCli < Formula
  desc "ReACKs command-line tool"
  homepage "https://hsuk.io"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/reacks/cli/reacks-cli-0.4.2-darwin-amd64.tar.gz"
      sha256 "72b1e2fc86033e7d3cca73f0efb45f3aee11f270c5282cd0939f37bad27275f5"
    else
      url "https://get.hsuk.io/reacks/cli/reacks-cli-0.4.2-darwin-arm64.tar.gz"
      sha256 "33d35c324c859322925fda61d5a37e27869df04880c2c8482e03f903d453cdeb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://get.hsuk.io/reacks/cli/reacks-cli-0.4.2-linux-amd64.tar.gz"
      sha256 "9f2e1a7abae4c50c6d07f49b64f377fe00ebece3f83d8164da3c07608c38fb49"
    else
      url "https://get.hsuk.io/reacks/cli/reacks-cli-0.4.2-linux-arm64.tar.gz"
      sha256 "3feb4591e8a7b1e7b9158fbfa339d277f6942db97a57e9587bb40d804fa72726"
    end
  end

  def install
    bin.install "reacks"
  end

  test do
    system "#{bin}/reacks", "version"
  end
end
