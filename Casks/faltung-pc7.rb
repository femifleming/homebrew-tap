cask "faltung-pc7" do
  version "1.5.0"
  sha256 "41723d57645e37b24f1ff5a72a87ff41e42c27459a33fb8705eb972ff2ad4cfb"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-pc7-macOS.zip"
  name "faltung-pc7"
  desc "faltung pc7: percussion (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-pc7-macOS/faltung pc7.vst3"
  app "faltung-pc7-macOS/faltung pc7.app", target: "faltung/faltung pc7.app"
  audio_unit_plugin "faltung-pc7-macOS/faltung pc7.component"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-pc7-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
