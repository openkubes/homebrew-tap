class Ok < Formula
  desc "OpenKubes cluster lifecycle CLI"
  homepage "https://github.com/openkubes/ok-cluster"
  version "1.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.3/ok-v1.2.3-darwin-arm64.tar.gz"
      sha256 "0d43002b3b0d616a806a6adf26baa6dcd6bed95027b3cedd136f8aed7ce9d488"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.3/ok-v1.2.3-darwin-amd64.tar.gz"
      sha256 "477c9b1095506ba7672a270c93934690917e3210e35276786c2780afdeae68ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.3/ok-v1.2.3-linux-arm64.tar.gz"
      sha256 "7a9c8eeb03f471939ff8ed3858e3c1dd0037382ce78fe8b24b81a3c64dadb470"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.3/ok-v1.2.3-linux-amd64.tar.gz"
      sha256 "e4e8a27a55ccdc3ed18456ef8417f1cc274d74a760c1d6ef891c522e9963d0fc"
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
