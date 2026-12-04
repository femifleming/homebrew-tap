cask "luftlinie" do
  version "1.3.1"
  sha256 "1e3d99bd01f99dc17a88b367a963b9a8289c97ecc22d37de78241906d52d6ea5"

  url "https://github.com/femifleming/luftlinie/releases/download/v#{version}/Luftlinie-macOS.zip"
  name "Luftlinie"
  name "Lotse"
  desc "Live air traffic as MIDI: an instrument (Luftlinie) and a MIDI processor (Lotse)"
  homepage "https://github.com/femifleming/luftlinie"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Luftlinie-macOS/Luftlinie/Luftlinie.app"
  app "Luftlinie-macOS/Lotse/Lotse.app"
  audio_unit_plugin "Luftlinie-macOS/Luftlinie/Luftlinie.component"
  audio_unit_plugin "Luftlinie-macOS/Lotse/Lotse.component"
  vst3_plugin "Luftlinie-macOS/Luftlinie/Luftlinie.vst3"
  vst3_plugin "Luftlinie-macOS/Lotse/Lotse.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine (before they're moved
  # into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Luftlinie-macOS"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Luftlinie"

  caveats <<~EOS
    Luftlinie reads live aircraft positions from open ADS-B services, so it needs a network connection
    (a built-in simulator plays without one). Lotse is a MIDI effect: put it in front of an instrument.
    Manual: Luftlinie-Manual.pdf on the release page.
  EOS
end
