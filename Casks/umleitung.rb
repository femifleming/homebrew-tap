cask "umleitung" do
  version "1.2.0"
  sha256 "f9cef79f6a9b4feaffb5b543e41b8023908bbd1c58dcc2c30fb3acdbe157c9fe"

  url "https://github.com/femifleming/umleitung/releases/download/v#{version}/umleitung-macOS.zip"
  name "umleitung"
  desc "Audio router, processor and recorder with virtual devices and app capture"
  homepage "https://github.com/femifleming/umleitung"

  livecheck do
    url :url
    strategy :github_latest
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
