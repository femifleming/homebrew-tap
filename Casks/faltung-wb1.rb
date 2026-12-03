cask "faltung-wb1" do
  version "1.5.0"
  sha256 "a6cce74d87922286ba41cf6d21b57868829ea17e4ec778b894715aafdd7ab7c3"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-wb1-macOS.zip"
  name "faltung-wb1"
  desc "faltung wb1: wub bass (sb1 stabs in DEEP mode) (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-wb1-macOS/faltung wb1.component"
  app "faltung-wb1-macOS/faltung wb1.app", target: "faltung/faltung wb1.app"
  vst3_plugin "faltung-wb1-macOS/faltung wb1.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-wb1-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
