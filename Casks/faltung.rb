cask "faltung" do
  version "1.5.0"
  sha256 "f9d3b6bc777b950bec3ba64c8e3ecc2045ad919e36b15d7a40270358ea68b94e"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-macOS.zip"
  name "faltung"
  desc "Microhouse and deep house drums, effects, bass, mastering, reverb, synths and a DAW"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "faltung-macOS/ConvoSolution/ConvoSolution.app", target: "faltung/ConvoSolution.app"
  app "faltung-macOS/ObliqSonic/ObliqSonic.app", target: "faltung/ObliqSonic.app"
  app "faltung-macOS/ObliqSound/ObliqSound.app", target: "faltung/ObliqSound.app"
  app "faltung-macOS/faltung bd1/faltung bd1.app", target: "faltung/faltung bd1.app"
  app "faltung-macOS/faltung cl8/faltung cl8.app", target: "faltung/faltung cl8.app"
  app "faltung-macOS/faltung cp6/faltung cp6.app", target: "faltung/faltung cp6.app"
  app "faltung-macOS/faltung dl4/faltung dl4.app", target: "faltung/faltung dl4.app"
  app "faltung-macOS/faltung fl7/faltung fl7.app", target: "faltung/faltung fl7.app"
  app "faltung-macOS/faltung gl8/faltung gl8.app", target: "faltung/faltung gl8.app"
  app "faltung-macOS/faltung hh4/faltung hh4.app", target: "faltung/faltung hh4.app"
  app "faltung-macOS/faltung kt1/faltung kt1.app", target: "faltung/faltung kt1.app"
  app "faltung-macOS/faltung kt2/faltung kt2.app", target: "faltung/faltung kt2.app"
  app "faltung-macOS/faltung mc3/faltung mc3.app", target: "faltung/faltung mc3.app"
  app "faltung-macOS/faltung ms0/faltung ms0.app", target: "faltung/faltung ms0.app"
  app "faltung-macOS/faltung pc7/faltung pc7.app", target: "faltung/faltung pc7.app"
  app "faltung-macOS/faltung rm3/faltung rm3.app", target: "faltung/faltung rm3.app"
  app "faltung-macOS/faltung rv5/faltung rv5.app", target: "faltung/faltung rv5.app"
  app "faltung-macOS/faltung sd2/faltung sd2.app", target: "faltung/faltung sd2.app"
  app "faltung-macOS/faltung sndstudio/faltung sndstudio.app", target: "faltung/faltung sndstudio.app"
  app "faltung-macOS/faltung sw6/faltung sw6.app", target: "faltung/faltung sw6.app"
  app "faltung-macOS/faltung tm9/faltung tm9.app", target: "faltung/faltung tm9.app"
  app "faltung-macOS/faltung wb1/faltung wb1.app", target: "faltung/faltung wb1.app"
  audio_unit_plugin "faltung-macOS/ConvoSolution/ConvoSolution.component"
  audio_unit_plugin "faltung-macOS/ObliqSonic/ObliqSonic.component"
  audio_unit_plugin "faltung-macOS/ObliqSound/ObliqSound.component"
  audio_unit_plugin "faltung-macOS/faltung bd1/faltung bd1.component"
  audio_unit_plugin "faltung-macOS/faltung cl8/faltung cl8.component"
  audio_unit_plugin "faltung-macOS/faltung cp6/faltung cp6.component"
  audio_unit_plugin "faltung-macOS/faltung dl4/faltung dl4.component"
  audio_unit_plugin "faltung-macOS/faltung fl7/faltung fl7.component"
  audio_unit_plugin "faltung-macOS/faltung gl8/faltung gl8.component"
  audio_unit_plugin "faltung-macOS/faltung hh4/faltung hh4.component"
  audio_unit_plugin "faltung-macOS/faltung kt1/faltung kt1.component"
  audio_unit_plugin "faltung-macOS/faltung kt2/faltung kt2.component"
  audio_unit_plugin "faltung-macOS/faltung mc3/faltung mc3.component"
  audio_unit_plugin "faltung-macOS/faltung ms0/faltung ms0.component"
  audio_unit_plugin "faltung-macOS/faltung pc7/faltung pc7.component"
  audio_unit_plugin "faltung-macOS/faltung rm3/faltung rm3.component"
  audio_unit_plugin "faltung-macOS/faltung rv5/faltung rv5.component"
  audio_unit_plugin "faltung-macOS/faltung sd2/faltung sd2.component"
  audio_unit_plugin "faltung-macOS/faltung sw6/faltung sw6.component"
  audio_unit_plugin "faltung-macOS/faltung tm9/faltung tm9.component"
  audio_unit_plugin "faltung-macOS/faltung wb1/faltung wb1.component"
  vst3_plugin "faltung-macOS/ConvoSolution/ConvoSolution.vst3"
  vst3_plugin "faltung-macOS/ObliqSonic/ObliqSonic.vst3"
  vst3_plugin "faltung-macOS/ObliqSound/ObliqSound.vst3"
  vst3_plugin "faltung-macOS/faltung bd1/faltung bd1.vst3"
  vst3_plugin "faltung-macOS/faltung cl8/faltung cl8.vst3"
  vst3_plugin "faltung-macOS/faltung cp6/faltung cp6.vst3"
  vst3_plugin "faltung-macOS/faltung dl4/faltung dl4.vst3"
  vst3_plugin "faltung-macOS/faltung fl7/faltung fl7.vst3"
  vst3_plugin "faltung-macOS/faltung gl8/faltung gl8.vst3"
  vst3_plugin "faltung-macOS/faltung hh4/faltung hh4.vst3"
  vst3_plugin "faltung-macOS/faltung kt1/faltung kt1.vst3"
  vst3_plugin "faltung-macOS/faltung kt2/faltung kt2.vst3"
  vst3_plugin "faltung-macOS/faltung mc3/faltung mc3.vst3"
  vst3_plugin "faltung-macOS/faltung ms0/faltung ms0.vst3"
  vst3_plugin "faltung-macOS/faltung pc7/faltung pc7.vst3"
  vst3_plugin "faltung-macOS/faltung rm3/faltung rm3.vst3"
  vst3_plugin "faltung-macOS/faltung rv5/faltung rv5.vst3"
  vst3_plugin "faltung-macOS/faltung sd2/faltung sd2.vst3"
  vst3_plugin "faltung-macOS/faltung sw6/faltung sw6.vst3"
  vst3_plugin "faltung-macOS/faltung tm9/faltung tm9.vst3"
  vst3_plugin "faltung-macOS/faltung wb1/faltung wb1.vst3"
  artifact "faltung-macOS/ObliqSonic/ObliqSonic.clap", target: "~/Library/Audio/Plug-Ins/CLAP/ObliqSonic.clap"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-macOS"],
        chdir:        ".",
        must_succeed: false
  end

  caveats <<~EOS
    Every faltung plug-in has a DEEP button (the former faltung deep plug-ins are that mode now).
    The apps are in /Applications/faltung. Partials and Cloudfin are their own casks.
    Single products: brew install --cask femifleming/tap/faltung-kt1 (and so on); see the tap's README.
  EOS
end
