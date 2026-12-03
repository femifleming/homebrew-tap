cask "faltung-sndstudio" do
  version "1.5.0"
  sha256 "cd3ff2a366569ba35f5e47429e4df8ead2eda198355e1d0d8fc2bc776461e8f8"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/faltung-sndstudio-macOS.zip"
  name "faltung-sndstudio"
  desc "faltung sndstudio: a standalone DAW built from the faltung suite"
  homepage "https://github.com/femifleming/faltung"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "faltung"
  depends_on :macos

  app "faltung-sndstudio-macOS/faltung sndstudio.app", target: "faltung/faltung sndstudio.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "faltung-sndstudio-macOS"],
        chdir:        ".",
        must_succeed: false
  end
end
