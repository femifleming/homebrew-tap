cask "umleitung" do
  version "1.5.0"
  sha256 "19d9c8c208fd09a903d2231e5afb8c56ea49b321aac473f29e6998fd31b8f1fb"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/umleitung-v#{version}/umleitung-macOS.zip"
  name "umleitung"
  desc "Audio router, processor and recorder with virtual devices and app capture"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags umleitung-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^umleitung[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on macos: :big_sur

  app "umleitung.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "umleitung.app"],
        chdir:        ".",
        must_succeed: false
  end

  uninstall delete: "/Library/Audio/Plug-Ins/HAL/umleitung.driver"

  zap trash: [
    "~/Library/Application Support/umleitung",
    "~/Library/Preferences/com.faltung.umleitung.plist",
  ]

  caveats <<~EOS
    umleitung's virtual devices need its audio driver: open umleitung, go to "virtual devices"
    and click "install the driver" (it asks for your password and restarts the Mac's audio).
    To capture other apps' sound, allow umleitung in System Settings > Privacy & Security >
    Screen & System Audio Recording when macOS asks.
  EOS
end
