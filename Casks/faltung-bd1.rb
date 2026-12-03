cask "faltung-bd1" do
  version "1.5.0"
  sha256 "1e8ca01cec2c04f8a19239c65bdd8416b153369f67150d848694b8a4c53cd262"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-bd1-macOS.zip"
  name "faltung-bd1"
  desc "faltung bd1: kick drum (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-bd1-macOS/faltung bd1.component"
  vst3_plugin "faltung-bd1-macOS/faltung bd1.vst3"
  app "faltung-bd1-macOS/faltung bd1.app", target: "faltung/faltung bd1.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-bd1-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
