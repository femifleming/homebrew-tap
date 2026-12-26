cask "wirewood" do
  version "0.5.0"
  sha256 "c70c7d87693d170f96d8b79fb9bcb5ef99ac2e8605e47dfbbd3c39e1b35981fe"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/wirewood-v#{version}/Wirewood-macOS.zip"
  name "Wirewood"
  desc "Workbench for learning to code for sound and hardware, lesson by lesson"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags wirewood-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^wirewood[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wirewood.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Wirewood.app"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Wirewood",
    "~/Library/WebKit/com.femifleming.wirewood",
  ]

  caveats <<~EOS
    Some modules run real tools when they are installed (clang, gforth, Ghostscript, uxn, LuaJIT,
    avr-gcc, arduino-cli); the lessons say which, and the rest work without them.
  EOS
end
