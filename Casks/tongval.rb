cask "tongval" do
  version "1.2.0"
  sha256 "8346e50f29b40e6b5209cc832c6928f95854c47ac8ceb11a2d74f555e05db1ff"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/tongval-v#{version}/Tongval-macos.zip"
  name "Tongval"
  desc "Dutch course, A0 to B1, with spoken lessons and pronunciation checks"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags tongval-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^tongval[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on :macos

  app "Tongval.app"

  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Tongval.app"],
        chdir:        ".",
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/Tongval"
end
