class Chaintable < Formula
  desc "Command-line client for Chaintable: on-chain SQL, live tables, chain state, and BlockX compute"
  homepage "https://github.com/haimingx/chaintable-cli"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.0/chaintable_0.9.0_darwin_arm64.tar.gz"
      sha256 "1a615c7456f6e2dceea19e010daa13e8f9a502450ce9e597aab679944ca1945c"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.0/chaintable_0.9.0_darwin_amd64.tar.gz"
      sha256 "2157c03e47753fc7003340780fbb22a0a72a31becc416038101861fe5b18706d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.0/chaintable_0.9.0_linux_arm64.tar.gz"
      sha256 "ed747a559a1f24c3b0dc049a1a7c8a77d7181c9f282746172d74ac677676a4e4"
    end
    on_intel do
      url "https://github.com/haimingx/chaintable-cli/releases/download/v0.9.0/chaintable_0.9.0_linux_amd64.tar.gz"
      sha256 "092b43a974843f9deeb4254f0b267f60ec6b6261e14a0249e89610a56836198e"
    end
  end

  def install
    bin.install "chaintable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaintable version")
  end
end
