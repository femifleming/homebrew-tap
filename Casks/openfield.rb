cask "openfield" do
  version "1.5.0"
  sha256 "990cfa78e5102994aa2960dbf40dd530edd62a4ac7991add301cd108fd2b7400"

  url "https://github.com/femifleming/poppsphere-bundle/releases/download/v#{version}/poppsphere-bundle-macOS.zip"
  name "openfield"
  desc "Openprocess as an Ambisonics encoder (1st-7th order, AmbiX)"
  homepage "https://github.com/femifleming/poppsphere-bundle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "poppsphere-bundle-macOS/openfield/openfield.app"
  audio_unit_plugin "poppsphere-bundle-macOS/openfield/openfield.component"
  audio_unit_plugin "poppsphere-bundle-macOS/openfield/openfield fx.component"
  vst3_plugin "poppsphere-bundle-macOS/openfield/openfield.vst3"
  vst3_plugin "poppsphere-bundle-macOS/openfield/openfield fx.vst3"
  artifact "poppsphere-bundle-macOS/openfield/openfield.clap", target: "~/Library/Audio/Plug-Ins/CLAP/openfield.clap"
  artifact "poppsphere-bundle-macOS/openfield/openfield fx.clap", target: "~/Library/Audio/Plug-Ins/CLAP/openfield fx.clap"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine (before they're moved
  # into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "poppsphere-bundle-macOS/openfield"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/openfield.settings"
end
