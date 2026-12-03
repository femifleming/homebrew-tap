cask "faltung-sd2" do
  version "1.5.0"
  sha256 "7746067498812d0525e6f1bc7e9221b565b4a4e70cedafdcf3ffc309ef992e9d"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-sd2-macOS.zip"
  name "faltung-sd2"
  desc "faltung sd2: snare drum (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-sd2-macOS/faltung sd2.component"
  vst3_plugin "faltung-sd2-macOS/faltung sd2.vst3"
  app "faltung-sd2-macOS/faltung sd2.app", target: "faltung/faltung sd2.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-sd2-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
