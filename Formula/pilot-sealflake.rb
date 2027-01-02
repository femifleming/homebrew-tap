class PilotSealflake < Formula
  desc "Synth for Orca with Teletype and Just Friends built in (app, VST3, LV2)"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/pilot"
  version "1.2.0"
  license "GPL-2.0-only"

  # macOS users: brew install --cask femifleming/tap/pilot-sealflake
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.1/Pilot-Sealflake-1.2.0-linux-x64.tar.gz"
      sha256 "15e175fe28fabe5ac409f7e69100b6faecd7d9e4ce0e05946e29d89388cdf5dd"
    end
    on_arm do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.1/Pilot-Sealflake-1.2.0-linux-arm64.tar.gz"
      sha256 "bba10b0b2b92a69ef28ee7d1cfee087461a7e6cf9280679bef5ada29c39266ff"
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
