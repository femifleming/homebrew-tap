cask "warteschleife" do
  version "2.14.0"
  sha256 "f90c6f9274802c470a53a24680bb13b5be0cae9570532088542a41a83f73ee77"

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
