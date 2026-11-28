cask "umleitung" do
  version "1.0.0,1.4.6"
  sha256 "90927feead77c8328d319fbe9456957585e2805751ac1e945f105c43530ad95a"

  url "https://github.com/femifleming/faltung/releases/download/v#{version.csv.second}/umleitung-macOS.zip"
  name "umleitung"
  desc "Audio router, processor and recorder with virtual devices and app capture"
  homepage "https://github.com/femifleming/faltung"

  # umleitung ships with faltung's releases (two versions: umleitung's own, and the faltung release it is in)
  livecheck do
    skip "Released with faltung"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "umleitung.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "umleitung.app"],
        chdir:        ".",
        must_succeed: false
  end

  uninstall delete: "/Library/Audio/Plug-Ins/HAL/umleitung.driver"

  zap trash: [
    "~/Library/Application Support/umleitung",
    "~/Library/Preferences/com.faltung.umleitung.plist",
  ]

  caveats <<~EOS
    umleitung's virtual devices need its audio driver: open umleitung, go to "virtual devices"
    and click "install the driver" (it asks for your password and restarts the Mac's audio).
    To capture other apps' sound, allow umleitung in System Settings > Privacy & Security >
    Screen & System Audio Recording when macOS asks.
  EOS
end
