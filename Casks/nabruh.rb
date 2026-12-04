cask "nabruh" do
  version "1.0.0"
  sha256 "fea1dde88f7307b6fa17c1e4109159835c3561465b94ae2a7251c56232833802"

  url "https://github.com/femifleming/nabruh/releases/download/v#{version}/Nabruh-macOS.zip"
  name "Nabruh"
  desc "Nabra, up close: the tapestry modular synth with a zoom and pan view (app, VST3, AU)"
  homepage "https://github.com/femifleming/nabruh"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Nabruh.app"
  audio_unit_plugin "Nabruh.component"
  vst3_plugin "Nabruh.vst3"

  # Builds are ad-hoc signed but not notarized: clear the quarantine flag
  # (before the app and plug-ins are moved into place) so Gatekeeper lets them open.
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Nabruh.app", "Nabruh.vst3", "Nabruh.component"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Nabruh",
    "~/Library/Application Support/Nabruh.settings",
  ]
end
