cask "tongval" do
  version "1.1.0"
  sha256 "bccb834736b89a9a805b1eb2ae5dff05585b1cb90f848c79621ff74f71f31204"

  url "https://github.com/femifleming/tongval/releases/download/v#{version}/Tongval-macos.zip"
  name "Tongval"
  desc "Dutch course, A0 to B1, with spoken lessons and pronunciation checks"
  homepage "https://github.com/femifleming/tongval"

  livecheck do
    url :url
    strategy :github_latest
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
