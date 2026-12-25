cask "luftlinie" do
  version "1.5.1"
  sha256 "31281276d29d7e6424309390cfe30edbbfb7a9d8c2acc6d89edb6292993c5c66"

  url "https://github.com/femifleming/luftlinie/releases/download/v#{version}/Luftlinie-macOS.zip"
  name "Luftlinie"
  name "Lotse"
  desc "Live air traffic as MIDI: a generator (Luftlinie) and a processor (Lotse)"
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

  # the Max for Live devices, when Ableton Live's User Library is in its usual place
  live_library = "#{Dir.home}/Music/Ableton/User Library"
  if File.directory?(live_library)
    live_devices = "#{live_library}/Presets/MIDI Effects/Max MIDI Effect"
    artifact "Luftlinie-macOS/Ableton Live/Luftlinie.amxd", target: "#{live_devices}/Luftlinie.amxd"
    artifact "Luftlinie-macOS/Ableton Live/Lotse.amxd", target: "#{live_devices}/Lotse.amxd"
  end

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
    (a built-in simulator plays without one). Neither one makes sound: put them in front of an instrument.
    Ableton Live: use the Max for Live devices, under User Library > Presets > MIDI Effects > Max MIDI Effect.
    Manual: Luftlinie-Manual.pdf on the release page.
  EOS
end
