cask "sondugrande" do
  version "1.1.0"
  sha256 "f55d738cbf02ba83951fdd2cb5f7c96ba0f697dae72db8a734d7414c725dc271"

  url "https://github.com/femifleming/sondugrande/releases/download/v#{version}/sondugrande-macOS-arm64.zip"
  name "Sondugrande"
  desc "Granular sound trajectories in 3D, encoded to Ambisonics (after SoundGrain)"
  homepage "https://github.com/femifleming/sondugrande"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "sondugrande-macOS-arm64/Sondugrande.app"

  # the builds are ad-hoc signed, not notarised: clear the download quarantine so they open
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "sondugrande-macOS-arm64/Sondugrande.app"],
        chdir:        ".",
        must_succeed: false
  end

  caveats <<~EOS
    The VST3 and CLAP plug-in is its own cask:
      brew install --cask femifleming/tap/sondugrande-plugin
  EOS
end
