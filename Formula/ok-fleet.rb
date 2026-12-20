# OK Fleet Homebrew formula — macOS, Linux and Linux-on-WSL2.
#
# Package (formula/tap) name: ok-fleet. Installed command: ok2.
#
# The release pipeline (scripts/release/formula.sh, driven by the signed
# SHA256SUMS) rewrites v1.2.0 and the four SHA-256 values. The bottle
# archives referenced here are the SAME qualified release archives consumed by
# every other channel (installer, DEB, RPM). WSL2 uses the on_linux blocks via
# Linuxbrew.
#
# Naming (owner-approved): product/repo stay "OK Fleet" / openkubes/ok-fleet;
# the CLI command is "ok2" (resolves the crowded "okf" binary-name collision);
# the distribution/package handle is "ok-fleet" (tap openkubes/tap/ok-fleet).
class OkFleet < Formula
  desc "Terminal interface for Kubernetes fleets — One Terminal. Any Cluster."
  homepage "https://github.com/openkubes/ok-fleet"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/openkubes/ok-fleet/releases/download/v1.2.0/ok2-v1.2.0-darwin-arm64.tar.gz"
      sha256 "b4100513f7561728299b1de9846395435705f3ca3a58d849b6e42a31c1389bb5"
    end
    on_intel do
      url "https://github.com/openkubes/ok-fleet/releases/download/v1.2.0/ok2-v1.2.0-darwin-amd64.tar.gz"
      sha256 "c09546069ef7a6540342a45afa68c83fa38f0e5174b4874b15eb72eb3e225224"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openkubes/ok-fleet/releases/download/v1.2.0/ok2-v1.2.0-linux-arm64.tar.gz"
      sha256 "78f211cdcf112787ce668bf9a38bd21c1c27876322cf585db2806e7e70d4c274"
    end
    on_intel do
      url "https://github.com/openkubes/ok-fleet/releases/download/v1.2.0/ok2-v1.2.0-linux-amd64.tar.gz"
      sha256 "281f12532e4f705a0b9b7d3c43c8b2a944c13c30370289f81db224b35bd3537e"
    end
  end

  def install
    bin.install "ok2"
    pkgshare.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
  end

  def caveats
    "OK Fleet is standalone and needs no OpenKubes Runtime. It reads your " \
    "existing kubeconfig read-only. Run: ok2 --help"
  end

  test do
    assert_match "OK Fleet", shell_output("#{bin}/ok2 --help")
  end
end
