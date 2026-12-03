cask "faltung-fl7" do
  version "1.5.0"
  sha256 "f50b091d7e65541848f818e7e74abb72f3475a0606326917f20530423b49225e"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-fl7-macOS.zip"
  name "faltung-fl7"
  desc "faltung fl7: filter (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-fl7-macOS/faltung fl7.vst3"
  audio_unit_plugin "faltung-fl7-macOS/faltung fl7.component"
  app "faltung-fl7-macOS/faltung fl7.app", target: "faltung/faltung fl7.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-fl7-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
