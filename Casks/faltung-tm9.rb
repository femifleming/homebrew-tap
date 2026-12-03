cask "faltung-tm9" do
  version "1.5.0"
  sha256 "19075c6424cc7323631c7677240ba550d9aec039009586b060e37cbda46da9db"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-tm9-macOS.zip"
  name "faltung-tm9"
  desc "faltung tm9: tom (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-tm9-macOS/faltung tm9.component"
  vst3_plugin "faltung-tm9-macOS/faltung tm9.vst3"
  app "faltung-tm9-macOS/faltung tm9.app", target: "faltung/faltung tm9.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-tm9-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
