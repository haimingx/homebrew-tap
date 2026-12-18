class Chaintable < Formula
  desc "Command-line client for Chaintable: on-chain SQL, live tables, chain state, and BlockX compute"
  homepage "https://github.com/haimingx/chaintable-cli"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.8.0/chaintable_0.8.0_darwin_arm64.tar.gz"
      sha256 "b88df6486887cb7e696a13f043a57043cd4551011466b2ec8799e02a36f404ab"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.8.0/chaintable_0.8.0_darwin_amd64.tar.gz"
      sha256 "439f45ec9b3ca7c0cd0bc6868685b8ddd8b9537eb4becb0c9f404950f8f23347"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.8.0/chaintable_0.8.0_linux_arm64.tar.gz"
      sha256 "543b133ab617ae3ddb0b81454d1476bd1061011d059517f858c8fb0a0757b11a"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.8.0/chaintable_0.8.0_linux_amd64.tar.gz"
      sha256 "93c43d0f9b00c8b8766b86c37df8fd2c556ac181fcd6811041deaf959925598d"
    end
  end

  def install
    bin.install "chaintable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaintable version")
  end
end
