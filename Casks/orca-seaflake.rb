cask "orca-seaflake" do
  arch arm: "arm64", intel: "x64"

  version "0.12.2"
  sha256 arm:   "11758bd70f62677ad2215c80ae7cc50d45b46bb81f9dc6461210bf121d8b48dd",
         intel: "a530dda522536bb19f4a8af38e69ee38e759415d775216ddaeea7281cb8a5b08"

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
