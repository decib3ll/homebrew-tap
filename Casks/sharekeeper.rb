cask "sharekeeper" do
  version "1.0.0"
  sha256 "20f0667693bbdac367cd38178e855354d8a2cdafbb20668d4c01da523c8f0648"

  url "https://github.com/decib3ll/sharekeeper/releases/download/v#{version}/ShareKeeper-#{version}.zip"
  name "ShareKeeper"
  desc "Keeps network shares mounted automatically"
  homepage "https://codeberg.org/bell/sharekeeper"

  livecheck do
    url :url
    strategy :github_latest
  end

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
    ShareKeeper is self-signed or ad-hoc signed and not notarized. Homebrew
    removes the quarantine flag during installation. If macOS still blocks it,
    allow it in System Settings > Privacy & Security > Open Anyway.
  EOS
end
