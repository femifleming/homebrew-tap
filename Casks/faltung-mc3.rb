cask "faltung-mc3" do
  version "1.5.0"
  sha256 "26628dc8c871bd5a590b5f0cda1652da309bcc17eba9ed5ecaf5352ce49d7a2d"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-mc3-macOS.zip"
  name "faltung-mc3"
  desc "faltung mc3: micro effect (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-mc3-macOS/faltung mc3.vst3"
  audio_unit_plugin "faltung-mc3-macOS/faltung mc3.component"
  app "faltung-mc3-macOS/faltung mc3.app", target: "faltung/faltung mc3.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-mc3-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
