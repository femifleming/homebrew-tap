cask "faltung-rv5" do
  version "1.5.0"
  sha256 "23dff942f15a4804e3b52dcbaf78293c16c5fe47f1b3c157a7eaccdee4374229"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-rv5-macOS.zip"
  name "faltung-rv5"
  desc "faltung rv5: room reverb (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  vst3_plugin "faltung-rv5-macOS/faltung rv5.vst3"
  audio_unit_plugin "faltung-rv5-macOS/faltung rv5.component"
  app "faltung-rv5-macOS/faltung rv5.app", target: "faltung/faltung rv5.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-rv5-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
