class Chaintable < Formula
  desc "Command-line client for Chaintable: on-chain SQL, live tables, chain state, and BlockX compute"
  homepage "https://github.com/haimingx/chaintable-cli"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.7.0/chaintable_0.7.0_darwin_arm64.tar.gz"
      sha256 "449feaef4ca4a10c5bb92a2acc1e51c295fe531dc57fbbc8d340de53a1a10af7"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.7.0/chaintable_0.7.0_darwin_amd64.tar.gz"
      sha256 "383b0636738a670e8092403f470dc3c090a94df5a6a7b6ba87b336a962e529a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.7.0/chaintable_0.7.0_linux_arm64.tar.gz"
      sha256 "08b8e600fceb6c220f7a7abcf5d5aec2fa18d4248a7ddc12e3e23fa139c9092a"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.7.0/chaintable_0.7.0_linux_amd64.tar.gz"
      sha256 "8d999f53721dc13075aceca09cc791b3aa0a9a8028c51061ce1434e0bdab7c21"
    end
  end

  def install
    bin.install "chaintable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaintable version")
  end
end
