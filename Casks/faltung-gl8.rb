cask "faltung-gl8" do
  version "1.5.0"
  sha256 "496c803bc238d9de209a58a9bd5b6cd4d89b98421a8b87d77e27611e8cedf901"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-gl8-macOS.zip"
  name "faltung-gl8"
  desc "faltung gl8: glue compressor (DEEP mode built in)"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  app "faltung-gl8-macOS/faltung gl8.app", target: "faltung/faltung gl8.app"
  audio_unit_plugin "faltung-gl8-macOS/faltung gl8.component"
  vst3_plugin "faltung-gl8-macOS/faltung gl8.vst3"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-gl8-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
