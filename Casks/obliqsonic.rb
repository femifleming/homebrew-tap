cask "obliqsonic" do
  version "1.5.0"
  sha256 "7234664ddbde2681c39bec126ef9ab410981318ca84856b67d4b53c5ef0da385"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/ObliqSonic-macOS.zip"
  name "obliqsonic"
  desc "ObliqSound as a third-order Ambisonics sound source, also a CLAP (part of faltung)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "ObliqSonic-macOS/ObliqSonic.component"
  app "ObliqSonic-macOS/ObliqSonic.app", target: "faltung/ObliqSonic.app"
  vst3_plugin "ObliqSonic-macOS/ObliqSonic.vst3"
  artifact "ObliqSonic-macOS/ObliqSonic.clap", target: "~/Library/Audio/Plug-Ins/CLAP/ObliqSonic.clap"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "ObliqSonic-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
