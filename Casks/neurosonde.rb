cask "neurosonde" do
  version "1.3.0"
  sha256 "57c8e64915734182dbdcd5b08284ad97466f98c830240643608fac6cacc64867"

  url "https://github.com/femifleming/neurosonde/releases/download/v#{version}/Neurosonde-macOS.zip"
  name "Neurosonde"
  name "Neurogrande"
  desc "Neural resynthesis effect with radio, weather and story-driven control"
  homepage "https://github.com/femifleming/neurosonde"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Neurosonde-macOS/Neurosonde/Neurosonde.app"
  app "Neurosonde-macOS/Neurogrande/Neurogrande.app"
  vst3_plugin "Neurosonde-macOS/Neurosonde/Neurosonde.vst3"
  vst3_plugin "Neurosonde-macOS/Neurogrande/Neurogrande.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine (before they're moved
  # into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Neurosonde-macOS"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Neurosonde"
end
