cask "sharekeeper@beta" do
  # Updated by .github/workflows/beta.yml in decib3ll/sharekeeper. The workflow
  # replaces `version` and `sha256`; keep the URL template below in sync with
  # the artifact naming there.
  version "1.0.0-beta.12"
  sha256 "7d898207cf525533a64965e9b33cec57aeb4d376722a2d57a40671f899f4dc4d"

  url "https://artifacts.quantumdev.org/repos/raw/forgejo-public/sharekeeper/beta/ShareKeeper-#{version}.zip"
  name "ShareKeeper Beta"
  desc "Keeps network shares mounted automatically (beta channel)"
  homepage "https://codeberg.org/bell/sharekeeper"

  livecheck do
    skip "Beta builds are published by GitHub Actions."
  end

  conflicts_with cask: "sharekeeper"
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "ShareKeeper.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/ShareKeeper.app"],
        must_succeed: false
  end

  uninstall quit: "org.codeberg.bell.sharekeeper"

  zap trash: [
    "~/Library/Application Support/ShareKeeper",
    "~/Library/Caches/org.codeberg.bell.sharekeeper",
    "~/Library/Preferences/org.codeberg.bell.sharekeeper.plist",
  ]

  caveats <<~EOS
    ShareKeeper beta installs the same app as the stable cask, so uninstall
    `sharekeeper` before installing `sharekeeper@beta`. Beta builds are not
    notarized. Homebrew removes the quarantine flag during installation. If
    macOS still blocks the app, allow it in System Settings > Privacy &
    Security > Open Anyway.
  EOS
end
