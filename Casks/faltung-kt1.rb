cask "faltung-kt1" do
  version "1.5.0"
  sha256 "516327f984d4c57240ac2570afeaad76b2bacc79d68b7fef0f51a807e445b6d3"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-kt1-macOS.zip"
  name "faltung-kt1"
  desc "faltung kt1: kit drum machine (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-kt1-macOS/faltung kt1.vst3"
  app "faltung-kt1-macOS/faltung kt1.app", target: "faltung/faltung kt1.app"
  audio_unit_plugin "faltung-kt1-macOS/faltung kt1.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-kt1-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
