cask "putz" do
  version "1.5.0"
  sha256 "1c6dd17d6dcbfa7ced71715f6a00cdefeb05abb662251265ded612594af12ae1"

  url "https://github.com/femifleming/faltung/releases/download/v#{version}/putz-macOS.zip"
  name "putz"
  desc "System cleaner: caches, leftovers, crash dumps, duplicates, startup items (part of the faltung suite)"
  homepage "https://github.com/femifleming/faltung"

  # putz ships with faltung's releases (it carries the faltung version)
  livecheck do
    url :url
    strategy :github_latest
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
