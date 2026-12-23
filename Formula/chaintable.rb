class Chaintable < Formula
  desc "Command-line client for Chaintable: on-chain SQL, live tables, chain state, and BlockX compute"
  homepage "https://github.com/haimingx/chaintable-cli"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.1/chaintable_0.9.1_darwin_arm64.tar.gz"
      sha256 "97cc9699d6134986b56f83ff0bb39009df588f4dcfa7d7a6ec1fadd37495d94c"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.1/chaintable_0.9.1_darwin_amd64.tar.gz"
      sha256 "1cfbe36c6171df74b24ccd3990c2cd1bc00b67c73b1698046281cd8842c6348a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.1/chaintable_0.9.1_linux_arm64.tar.gz"
      sha256 "c3468b7dab5e882d14e70a71ffa219cb6b11bbf6b922db32ebcd9af24c0d742b"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.1/chaintable_0.9.1_linux_amd64.tar.gz"
      sha256 "e2f052f2096846205bec60f2761b143b989c0af9849352ee5c2e87056a826d92"
    end
  end

  def install
    bin.install "chaintable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaintable version")
  end
end
