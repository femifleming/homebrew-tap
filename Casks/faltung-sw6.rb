cask "faltung-sw6" do
  version "1.5.0"
  sha256 "304615493a7b6e978d9eccf1d2a9d0abdc4eb2423a0b7545a908ca7ee3e418bf"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-sw6-macOS.zip"
  name "faltung-sw6"
  desc "faltung sw6: swing (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-sw6-macOS/faltung sw6.vst3"
  audio_unit_plugin "faltung-sw6-macOS/faltung sw6.component"
  app "faltung-sw6-macOS/faltung sw6.app", target: "faltung/faltung sw6.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-sw6-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
