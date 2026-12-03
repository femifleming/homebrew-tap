cask "faltung-ms0" do
  version "1.5.0"
  sha256 "b65cef88a6ab92db769d8b42fb5aa5829ce092f3d432d75b62ef482fa387fe83"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-ms0-macOS.zip"
  name "faltung-ms0"
  desc "faltung ms0: mastering chain"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-ms0-macOS/faltung ms0.vst3"
  app "faltung-ms0-macOS/faltung ms0.app", target: "faltung/faltung ms0.app"
  audio_unit_plugin "faltung-ms0-macOS/faltung ms0.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-ms0-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
