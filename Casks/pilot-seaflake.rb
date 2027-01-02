cask "pilot-seaflake" do
  version "1.2.1,0.12.2"
  sha256 "1589e2890b4d1fdaf8046084b4288003f0aaaf91c3b648464d00b9cfe856e0a1"

  url "https://github.com/femifleming/orca_seaflake/releases/download/v#{version.csv.second}/Pilot-Seaflake-#{version.csv.first}-macos.zip"
  name "pilot seaflake"
  desc "Synth for Orca with Teletype and Just Friends built in"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/pilot"

  # Pilot ships inside Orca Seaflake's releases (two versions): scripts/update-homebrew.sh in the repo bumps it
  livecheck do
    skip "Released with Orca Seaflake"
  end

  depends_on :macos

  app "Pilot Seaflake #{version.csv.first}/Pilot Seaflake.app"
  audio_unit_plugin "Pilot Seaflake #{version.csv.first}/Pilot Seaflake.component"
  vst3_plugin "Pilot Seaflake #{version.csv.first}/Pilot Seaflake.vst3"

  # ad-hoc signed, not notarised: clear the download quarantine (before they're moved into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "."],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Pilot Seaflake",
    "~/Library/Application Support/Pilot Seaflake.settings",
    "~/Library/Application Support/Pilot Sealflake",
    "~/Library/Application Support/Pilot Sealflake.settings",
  ]
end
