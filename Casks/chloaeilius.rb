cask "chloaeilius" do
  version "0.5.0"
  sha256 "6ab5ec3a4cfbc301458d6d6d2c1317601c1f46f2eb1d4942f7624fad3d770499"

  url "https://github.com/femifleming/chloaelis/releases/download/chloaeilius-v#{version}/Chloaeilius-macOS.zip"
  name "chloaeilius"
  desc "Chloaelis as spatial audio: an Ambisonics encoder"
  homepage "https://github.com/femifleming/chloaelis/tree/main/Chloaeilius"

  livecheck do
    url :url
    regex(/^chloaeilius[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on :macos

  app "Chloaeilius/Chloaeilius.app"
  audio_unit_plugin "Chloaeilius/Chloaeilius.component"
  vst3_plugin "Chloaeilius/Chloaeilius.vst3"
  artifact "Chloaeilius/Chloaeilius.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Chloaeilius.clap"

  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Chloaeilius/Chloaeilius.app",
                       "Chloaeilius/Chloaeilius.component", "Chloaeilius/Chloaeilius.vst3",
                       "Chloaeilius/Chloaeilius.clap"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Chloaeilius"
end
