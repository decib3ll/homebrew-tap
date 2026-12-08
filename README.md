# Homebrew Tap

Homebrew casks and formulas for [decib3ll](https://github.com/decib3ll) projects.

## ShareKeeper

```sh
brew install --cask decib3ll/tap/sharekeeper
```

ShareKeeper keeps SMB, FTP, NFS, WebDAV, and WebDAVS shares mounted on macOS.

- [Codeberg](https://codeberg.org/bell/sharekeeper)
- [GitHub mirror](https://github.com/decib3ll/sharekeeper)

### Beta

```sh
brew install --cask decib3ll/tap/sharekeeper@beta
```

Beta builds come from the latest `main` commit and are published to
`https://artifacts.quantumdev.org/repos/raw/forgejo-public/sharekeeper/beta/`.
The beta cask installs the same app as the stable cask; uninstall one before
installing the other.

## cadence-probe-agent

```sh
brew install decib3ll/tap/cadence-probe-agent
brew services start cadence-probe-agent
```

The Cadence probe agent runs private-network and edge checks for
[Cadence](https://status.quantumdev.org). Configure it with
`~/.config/cadence/probe-agent/config.toml` and
`~/.config/cadence/probe-agent/agent.env`; qops manages both on managed hosts.

Release archives are published as GitHub releases on this tap while the Cadence
Forgejo release workflow is being set up. The formula pins each archive URL and
SHA-256; replace the URLs with the Forgejo release base when that becomes the
canonical source. The `arm64_sequoia` bottle is required for onyx because its
Xcode/CLT toolchain is too old for Homebrew 7 source builds.

- [cadence-probe-agent releases](https://github.com/decib3ll/homebrew-tap/releases)

