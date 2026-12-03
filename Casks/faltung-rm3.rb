cask "faltung-rm3" do
  version "1.5.0"
  sha256 "32a03403ff97390b77d110d04b7d0a9e580d94b08ad3ec0582c5e9fff463ee8e"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-rm3-macOS.zip"
  name "faltung-rm3"
  desc "faltung rm3: rimshot (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-rm3-macOS/faltung rm3.vst3"
  app "faltung-rm3-macOS/faltung rm3.app", target: "faltung/faltung rm3.app"
  audio_unit_plugin "faltung-rm3-macOS/faltung rm3.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-rm3-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
