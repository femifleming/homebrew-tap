class PilotSealflake < Formula
  desc "Synth for Orca with Teletype and Just Friends built in (app, VST3, LV2)"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/pilot"
  version "1.2.0"
  license "GPL-2.0-only"

  # macOS users: brew install --cask femifleming/tap/pilot-sealflake
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.11.4/Pilot-Sealflake-1.2.0-linux-x64.tar.gz"
      sha256 "584a34f3ad37b390e2b0d8c35ed55b5b0123c99d4577c047375abf49badeda33"
    end
    on_arm do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.11.4/Pilot-Sealflake-1.2.0-linux-arm64.tar.gz"
      sha256 "076d9c1f6c490dceeac557ac979a30c4cb74c96c1b2ea55233ab87221f071b50"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"pilot-sealflake"
  end

  def caveats
    <<~EOS
      The plug-ins are in #{opt_libexec}. To make your DAW see them:
        mkdir -p ~/.vst3 ~/.lv2
        ln -sf "#{opt_libexec}/Pilot Sealflake.vst3" ~/.vst3/
        ln -sf "#{opt_libexec}/Pilot Sealflake.lv2" ~/.lv2/
      Pilot needs the usual desktop libraries (ALSA, FreeType, fontconfig, X11).
    EOS
  end

  test do
    assert_predicate libexec/"pilot-sealflake", :executable?
    assert_predicate libexec/"Pilot Sealflake.vst3", :directory?
    assert_predicate libexec/"Pilot Sealflake.lv2", :directory?
  end
end
