class Knipsel < Formula
  desc "MIDI granular sampler for Orca (app, VST3, LV2)"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/knipsel"
  version "1.1.0"

  # macOS users: brew install --cask femifleming/tap/knipsel
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.2/Knipsel-1.1.0-linux-x64.tar.gz"
      sha256 "d03ffefdb95fa9fd4b50886d79d6e4806c809c1d862344374ce048ea840cdff5"
    end
    on_arm do
      url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.2/Knipsel-1.1.0-linux-arm64.tar.gz"
      sha256 "c795cc74ce8717707a8d4de2f4987b66f34ae25adc2aa4b1b61672a1d408e212"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"knipsel"
  end

  def caveats
    <<~EOS
      The plug-ins are in #{opt_libexec}. To make your DAW see them:
        mkdir -p ~/.vst3 ~/.lv2
        ln -sf "#{opt_libexec}/Knipsel.vst3" ~/.vst3/
        ln -sf "#{opt_libexec}/Knipsel.lv2" ~/.lv2/
    EOS
  end

  test do
    assert_predicate libexec/"knipsel", :executable?
    assert_predicate libexec/"Knipsel.vst3", :directory?
  end
end
