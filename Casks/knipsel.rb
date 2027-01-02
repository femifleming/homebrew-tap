cask "knipsel" do
  version "1.1.0,0.12.2"
  sha256 "8f6a701d497575e98d070b2cfe6862a7c7d72e2df7ea73fca3b57e9f2ec9260c"

  url "https://github.com/femifleming/orca_seaflake/releases/download/v#{version.csv.second}/Knipsel-#{version.csv.first}-macos.zip"
  name "knipsel"
  desc "MIDI granular sampler for Orca"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/knipsel"

  # Knipsel ships inside Orca Seaflake's releases (two versions): scripts/update-homebrew.sh in the repo bumps it
  livecheck do
    skip "Released with Orca Seaflake"
  end

  depends_on :macos

  app "Knipsel #{version.csv.first}/Knipsel.app"
  audio_unit_plugin "Knipsel #{version.csv.first}/Knipsel.component"
  vst3_plugin "Knipsel #{version.csv.first}/Knipsel.vst3"

  # ad-hoc signed, not notarised: clear the download quarantine (before they're moved into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "."],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Cassetter"
end
