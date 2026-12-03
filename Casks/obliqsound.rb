cask "obliqsound" do
  version "1.5.0"
  sha256 "d4076391f52a43cdde1b080619962f53b964183a6e69fe0881629582ed43d1d5"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/ObliqSound-macOS.zip"
  name "obliqsound"
  desc "Polyphonic synthesizer and field-recording instrument (part of faltung)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  app "ObliqSound-macOS/ObliqSound.app", target: "faltung/ObliqSound.app"
  audio_unit_plugin "ObliqSound-macOS/ObliqSound.component"
  vst3_plugin "ObliqSound-macOS/ObliqSound.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "ObliqSound-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
