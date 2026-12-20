class Ok < Formula
  desc "OpenKubes cluster lifecycle CLI"
  homepage "https://github.com/openkubes/ok-cluster"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.0/ok-v1.2.0-darwin-arm64.tar.gz"
      sha256 "621e455929a1ee0f55be2fa4742ab82e63e38a6be415b8d1933cbfe18733ee95"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.0/ok-v1.2.0-darwin-amd64.tar.gz"
      sha256 "73c04a63d4efc2d86e24d93011f7f8bc3cda62f7b2b2790465b15811109b07d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.0/ok-v1.2.0-linux-arm64.tar.gz"
      sha256 "838612f17012ed2e706fd29f4819ddd6eb075148d0db1c3a6dbc038db79840cc"
    end
    on_intel do
      url "https://github.com/openkubes/ok-cluster/releases/download/v1.2.0/ok-v1.2.0-linux-amd64.tar.gz"
      sha256 "f78ca365a29460999da8519887e5f4b7dec55900a1bd61eea36472a86f6c5d87"
    end
  end

  def install
    libexec.install "ok-cluster", "ok-linux", "release.txt"
    libexec.install "THIRD_PARTY_LICENSES" if File.directory?("THIRD_PARTY_LICENSES")
    bin.install_symlink libexec/"ok-cluster/.tools/bin/ok"
  end

  test do
    assert_match "v#{version} ", shell_output("#{bin}/ok version")
    # The bundle verifier invokes Git without Homebrew's shim environment.
    ENV.prepend_path "PATH", "/usr/bin"
    config = testpath/"config.json"
    system bin/"ok", "config", "init", "--config", config, "--yes"
    assert_match "release bundle, release.txt matches",
                 shell_output("#{bin}/ok config show --config #{config}")
  end
end
