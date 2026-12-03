cask "faltung-hh4" do
  version "1.5.0"
  sha256 "1ad7fe1a867c33b48be121c2aee681871f5f255919e94b85a043952f4130e072"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-hh4-macOS.zip"
  name "faltung-hh4"
  desc "faltung hh4: hi-hats (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-hh4-macOS/faltung hh4.component"
  vst3_plugin "faltung-hh4-macOS/faltung hh4.vst3"
  app "faltung-hh4-macOS/faltung hh4.app", target: "faltung/faltung hh4.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-hh4-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
