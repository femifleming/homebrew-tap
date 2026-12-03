cask "oneirophone" do
  version "1.0.0"
  sha256 "7d972503307a6ad47a82412c185a3d8da02b3afb330fa314b8a5ef518be773de"

  url "https://github.com/femifleming/oneirophone/releases/download/v#{version}/Oneirophone-macOS.tar.gz"
  name "Oneirophone"
  desc "Difference-tone instrument: tones you hear that are not in the speakers"
  homepage "https://github.com/femifleming/oneirophone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Oneirophone/Standalone/Oneirophone.app"
  audio_unit_plugin "Oneirophone/AU/Oneirophone.component"
  vst3_plugin "Oneirophone/VST3/Oneirophone.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Oneirophone"],
        chdir:        ".",
        must_succeed: false
  end
end
