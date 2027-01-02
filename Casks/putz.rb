cask "putz" do
  version "1.7.0"
  sha256 "acbabcdf4eb44cec30c272afe12a83d9c351cec0b709ea42d81d8cca32b357ec"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/putz-v#{version}/putz-macOS.zip"
  name "putz"
  desc "System cleaner: caches, leftovers, crash dumps, duplicates, startup items"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags putz-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^putz[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on macos: :monterey

  app "putz.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "putz.app"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.faltung.putz.plist"
end
