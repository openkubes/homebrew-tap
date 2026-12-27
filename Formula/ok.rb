class Ok < Formula
  desc "OpenKubes cluster lifecycle CLI"
  homepage "https://github.com/openkubes/ok-cluster"
  version "1.2.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.4/ok-v1.2.4-darwin-arm64.tar.gz"
      sha256 "b24ffeb9e875587e2950dae22f3a38f4c1e2a4ac4686afffaaa176da28bb2be3"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.4/ok-v1.2.4-darwin-amd64.tar.gz"
      sha256 "576e82ebe5df19ec4c0aed5f83b7b2b4fcd8e9b8a76b8d9be99552f9c05cd60e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.4/ok-v1.2.4-linux-arm64.tar.gz"
      sha256 "b084ffae149ada88d426ebf3f524c57c8d670536c4b36d4f923fab69ffac52de"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.4/ok-v1.2.4-linux-amd64.tar.gz"
      sha256 "0abc7c6de045d681e8ac57676a4aabcfba7bc772198c5fa8025db23cb9551a1c"
    end
  end

  def install
    libexec.install "ok-cluster", "ok-linux", "release.txt"
    libexec.install "THIRD_PARTY_LICENSES" if File.directory?("THIRD_PARTY_LICENSES")
    bin.install_symlink libexec/"ok-cluster/.tools/bin/ok"
  end

  test do
    assert_match "v#{version} ", shell_output("#{bin}/ok version")
  end
end
