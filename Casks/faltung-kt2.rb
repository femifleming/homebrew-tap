cask "faltung-kt2" do
  version "1.5.0"
  sha256 "3e8c923f1c198fe60645cf6ce8440e6f8380935819984eabbebb31e812f62c46"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-kt2-macOS.zip"
  name "faltung-kt2"
  desc "faltung kt2: loop slicer and sequencer (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-kt2-macOS/faltung kt2.component"
  app "faltung-kt2-macOS/faltung kt2.app", target: "faltung/faltung kt2.app"
  vst3_plugin "faltung-kt2-macOS/faltung kt2.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-kt2-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
