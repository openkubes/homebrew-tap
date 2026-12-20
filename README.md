# OpenKubes Homebrew tap

```sh
brew tap openkubes/tap
brew trust openkubes/tap   # Homebrew 7 and later: allow formulae from this tap
brew install ok-fleet      # installs the ok2 command
```

Homebrew 7 refuses to load formulae from a third-party tap until you trust it
("Refusing to load formula … from untrusted tap"). `brew trust openkubes/tap`
records that decision for this tap only; `brew untrust openkubes/tap` reverts it.
Older Homebrew versions do not need this step.

**Troubleshooting:** if `ok2 --help` still runs a different build, an earlier
`ok2` (for example `~/.local/bin/ok2` from the installer) comes first on your
`PATH`. `which -a ok2` lists every copy in order; remove the one you no longer
want, or put `$(brew --prefix)/bin` first, then run `hash -r`.

`ok-fleet` installs the signed, reproducible release archives of
[OpenKubes Fleet](https://github.com/openkubes/ok-fleet) (macOS and Linux,
arm64 and amd64), pinned by SHA-256 to the release's Sigstore-signed
`SHA256SUMS`. Verification: see
[Verifying releases and macOS](https://github.com/openkubes/ok-fleet/blob/v1.2.0/docs/release/VERIFYING-AND-MACOS.md).

Apache-2.0 · An open-source project by Kubernauts GmbH.
