cask "orca-seaflake" do
  arch arm: "arm64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "8ec3ccc8ca6f1d61cb156ccd2f5225c9e688cdd7b7e3d55b535c0b47926b705c",
         intel: "e9aeda6d215d2d8c7606cf5f17d8aafcaff0ff380934915c44dee9aac764e1b7"

  url "https://github.com/femifleming/orca_seaflake/releases/download/v#{version}/Orca-Seaflake-#{version}-darwin-#{arch}.zip"
  name "orca seaflake"
  desc "Live-coding grid sequencer for MIDI, OSC and UDP"
  homepage "https://github.com/femifleming/orca_seaflake"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Orca-Seaflake.app"

  # ad-hoc signed, not notarised: clear the download quarantine so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Orca-Seaflake.app"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Orca Seaflake",
    "~/Library/Preferences/com.femifleming.orcaseaflake.plist",
  ]
end
