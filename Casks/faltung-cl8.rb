cask "faltung-cl8" do
  version "1.5.0"
  sha256 "fdf867895b39aaf19d0807e68f7b91ace4e2bf01469d3891bec099ca36dea705"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-cl8-macOS.zip"
  name "faltung-cl8"
  desc "faltung cl8: click (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  audio_unit_plugin "faltung-cl8-macOS/faltung cl8.component"
  app "faltung-cl8-macOS/faltung cl8.app", target: "faltung/faltung cl8.app"
  vst3_plugin "faltung-cl8-macOS/faltung cl8.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-cl8-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
