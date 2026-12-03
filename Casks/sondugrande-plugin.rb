cask "sondugrande-plugin" do
  version "1.1.0"
  sha256 "d9c7efa151d3f7544ac8fe49fc7ae0a40a4d7173c0064ca8188423adb9d11faf"

  url "https://github.com/femifleming/sondugrande/releases/download/v#{version}/sondugrande-plugin-macOS-universal.zip"
  name "Sondugrande plug-in"
  desc "Sondugrande's 3D grain trajectories as a VST3 and CLAP plug-in (Ambisonics)"
  homepage "https://github.com/femifleming/sondugrande"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  vst3_plugin "Sondugrande-plugin/Sondugrande.vst3"
  artifact "Sondugrande-plugin/Sondugrande.clap", target: "~/Library/Audio/Plug-Ins/CLAP/Sondugrande.clap"

  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Sondugrande-plugin"],
        chdir:        ".",
        must_succeed: false
  end
end
