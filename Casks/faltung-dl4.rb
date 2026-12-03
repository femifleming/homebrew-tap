cask "faltung-dl4" do
  version "1.5.0"
  sha256 "a333b50bc2a834c5a8467b4b5a3650b3010f0f366444da48dee16e6436767fee"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-dl4-macOS.zip"
  name "faltung-dl4"
  desc "faltung dl4: dub delay (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-dl4-macOS/faltung dl4.vst3"
  audio_unit_plugin "faltung-dl4-macOS/faltung dl4.component"
  app "faltung-dl4-macOS/faltung dl4.app", target: "faltung/faltung dl4.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-dl4-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
