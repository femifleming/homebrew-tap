cask "kaats" do
  version "1.0.0"
  sha256 "30ab13ce777ecbde72406239828475763620e18a24bfaae68baf08cd190a67b6"

  url "https://github.com/femifleming/kaats/releases/download/v#{version}/Kaats-macOS.zip"
  name "Kaats"
  desc "Ping pong delay that is a ball in a box"
  homepage "https://github.com/femifleming/kaats"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  audio_unit_plugin "Kaats-macOS/Kaats.component"
  vst3_plugin "Kaats-macOS/Kaats.vst3"

  # the build is ad-hoc signed, not notarised: clear the download quarantine (before the plug-ins
  # are moved into place) so they load
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Kaats-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
