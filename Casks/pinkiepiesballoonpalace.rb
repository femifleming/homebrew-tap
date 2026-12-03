cask "pinkiepiesballoonpalace" do
  version "0.4.0"
  sha256 "870c4f31f820d1808ac0968dd62bbd8a3c3869e96ec9591902f8df550ca79b9b"

  url "https://github.com/femifleming/pinkiepiesballoonshop/releases/download/balloonpalace-v#{version}/PinkiePiesBalloonPalace-macOS.zip"
  name "pinkie pie's balloon palace"
  desc "Spatial audio Balloon Shop: an Ambisonics encoder, 1st to 7th order"
  homepage "https://github.com/femifleming/pinkiepiesballoonshop/tree/main/BalloonPalace"

  livecheck do
    url :url
    regex(/^balloonpalace[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on :macos

  app "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.app"
  audio_unit_plugin "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.component"
  vst3_plugin "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.vst3"
  artifact "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Pinkie Pies Balloon Palace.clap"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine (before they're moved
  # into place) so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.app",
                       "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.component",
                       "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.vst3",
                       "Pinkie Pies Balloon Palace/Pinkie Pies Balloon Palace.clap"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Pinkie Pies Balloon Shop/Balloon Palace last patch.xml",
    "~/Library/Application Support/Mellyloon/Mellyloon last patch.xml",
    "~/Library/Application Support/Mellyloon.settings",
    "~/Library/Application Support/Pinkie Pies Balloon Palace.settings",
  ]
end
