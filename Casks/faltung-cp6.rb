cask "faltung-cp6" do
  version "1.5.0"
  sha256 "54c0f818791615641153311cd288726b0a7f2c58cc7a89a758db895ec8a918d0"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-cp6-macOS.zip"
  name "faltung-cp6"
  desc "faltung cp6: handclap (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-cp6-macOS/faltung cp6.vst3"
  app "faltung-cp6-macOS/faltung cp6.app", target: "faltung/faltung cp6.app"
  audio_unit_plugin "faltung-cp6-macOS/faltung cp6.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-cp6-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
