cask "cloudfin" do
  version "1.5.0"
  sha256 "99193ac5a325967bd10f67ad27a6cdb264eb65869e402bf7896614f6449114f1"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/Cloudfin-macOS.zip"
  name "cloudfin"
  desc "Dreamy, floating multi-effect in any order (part of faltung)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  vst3_plugin "Cloudfin-macOS/Cloudfin.vst3"
  app "Cloudfin-macOS/Cloudfin.app"
  audio_unit_plugin "Cloudfin-macOS/Cloudfin.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Cloudfin-macOS"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Cloudfin.settings",
    "~/Library/Application Support/Cloudfin",
  ]
end
