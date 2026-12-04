cask "flugschreiber" do
  version "1.0.0"
  sha256 "98d25d6e56a2b031ad0ef7831c29bfb14f8a6901dbe945dfd799b714004a693d"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/flugschreiber-v#{version}/Flugschreiber-macOS.zip"
  name "Flugschreiber"
  desc "Notes, and everything for applying to residencies, grants and open calls"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags flugschreiber-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^flugschreiber[._-]v?(\d+(?:\.\d+)+)$/i)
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

  app "Flugschreiber.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "Flugschreiber.app"],
        chdir:        ".",
        must_succeed: false
  end

  # no zap: the notes live in ~/Library/Application Support/Flugschreiber and are yours to keep

  caveats <<~EOS
    Your notes are kept in ~/Library/Application Support/Flugschreiber (with backups and versions).
    Uninstalling the app leaves them where they are.
  EOS
end
