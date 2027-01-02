class PilotSeaflake < Formula
  desc "Synth for Orca with Teletype and Just Friends built in (app, VST3, LV2)"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/pilot"
  version "1.2.1"
  license "GPL-2.0-only"

  # macOS users: brew install --cask femifleming/tap/pilot-seaflake
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.2/Pilot-Seaflake-1.2.1-linux-x64.tar.gz"
      sha256 "3e0918a9b90b6383c2a16f8de6aa27d1327ff38732be94ace1b1b306c1b8ce5d"
    end
    on_arm do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.2/Pilot-Seaflake-1.2.1-linux-arm64.tar.gz"
      sha256 "ce5f0c2d87c441365ea56e27dac79118ad79cdc49ae438e3f43f7475a460d392"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"pilot-seaflake"
  end

  def caveats
    <<~EOS
      The plug-ins are in #{opt_libexec}. To make your DAW see them:
        mkdir -p ~/.vst3 ~/.lv2
        ln -sf "#{opt_libexec}/Pilot Seaflake.vst3" ~/.vst3/
        ln -sf "#{opt_libexec}/Pilot Seaflake.lv2" ~/.lv2/
      Pilot needs the usual desktop libraries (ALSA, FreeType, fontconfig, X11).
    EOS
  end

  test do
    assert_predicate libexec/"pilot-seaflake", :executable?
    assert_predicate libexec/"Pilot Seaflake.vst3", :directory?
    assert_predicate libexec/"Pilot Seaflake.lv2", :directory?
  end
end
