cask "putz" do
  version "1.0.0,1.4.6"
  sha256 "28bac5e532bb5890cf19f3c487ec1b1cc7317a17dd9b2930a4b5fa5e1a984520"

  url "https://github.com/femifleming/faltung/releases/download/v#{version.csv.second}/putz-macOS.zip"
  name "putz"
  desc "System cleaner: caches, leftovers, crash dumps, duplicates, startup items (part of the faltung suite)"
  homepage "https://github.com/femifleming/faltung"

  # putz ships with faltung's releases (two versions: putz's own, and the faltung release it is in)
  livecheck do
    skip "Released with faltung"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "putz.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "putz.app"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.faltung.putz.plist"
end
