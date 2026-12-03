cask "leitner" do
  version "0.6.0"
  sha256 "c22356c920e391689ad7329e3eee9a4b235167e4b7c3adc0045cce4d3ba50028"

  url "https://github.com/femifleming/leitner/releases/download/v#{version}/Leitner-macOS.zip"
  name "leitner"
  desc "Spatialization after Bernhard Leitner and Iannis Xenakis (Ambisonics)"
  homepage "https://github.com/femifleming/leitner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Leitner/Leitner.app"
  audio_unit_plugin "Leitner/Leitner.component"
  vst3_plugin "Leitner/Leitner.vst3"
  artifact "Leitner/Leitner.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Leitner.clap"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine (before they're moved
  # into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Leitner/Leitner.app",
                       "Leitner/Leitner.component", "Leitner/Leitner.vst3", "Leitner/Leitner.clap"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Leitner",
    "~/Library/Application Support/Leitner.settings",
  ]
end
