cask "convosolution" do
  version "1.5.0"
  sha256 "f8264a756228e02d680c82631626eed81c6c7acc798b66ad304718ea6da1d43f"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/ConvoSolution-macOS.zip"
  name "convosolution"
  desc "Convolution reverb with an LFO matrix (part of faltung)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  app "ConvoSolution-macOS/ConvoSolution.app", target: "faltung/ConvoSolution.app"
  audio_unit_plugin "ConvoSolution-macOS/ConvoSolution.component"
  vst3_plugin "ConvoSolution-macOS/ConvoSolution.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "ConvoSolution-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
