cask "partials" do
  version "1.5.0"
  sha256 "2a61666d06a440f1f35d87694ba0ec448ab097fb3f6720d6a0ab21ef22ee11fd"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/Partials-macOS.zip"
  name "partials"
  desc "Additive synthesizer with image resynthesis (part of faltung)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  vst3_plugin "Partials-macOS/Partials.vst3"
  app "Partials-macOS/Partials.app"
  audio_unit_plugin "Partials-macOS/Partials.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Partials-macOS"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Partials"
end
