cask "warteschleife" do
  version "2.11.0"
  sha256 "a1709401b40440b67eb90dea89dbccd784132a1ed6970fe3a9a181aafff72796"

  url "https://github.com/femifleming/bordwerkzeug/releases/download/warteschleife-v#{version}/Warteschleife-macOS.zip"
  name "warteschleife"
  desc "Music player with smart playlists by bpm, genre, label and vibe"
  homepage "https://github.com/femifleming/bordwerkzeug"

  # one repository, several apps: this one's releases are the tags warteschleife-v<version>
  livecheck do
    url "https://github.com/femifleming/bordwerkzeug"
    regex(/^warteschleife[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on macos: :sonoma

  app "warteschleife.app"

  # ad-hoc signed, not notarised: clear the download quarantine (before it's moved into place) so it opens
  preflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "warteschleife.app"],
        chdir:        ".",
        must_succeed: false
  end

  # no zap: what it learns lives in ~/Library/Application Support/warteschleife and is yours to keep

  caveats <<~EOS
    Your music files are never changed. What warteschleife learns is kept in
    ~/Library/Application Support/warteschleife; uninstalling leaves it there.
  EOS
end
