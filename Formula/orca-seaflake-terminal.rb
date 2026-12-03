class OrcaSeaflakeTerminal < Formula
  desc "Orca Seaflake live-coding grid sequencer for the terminal, with Song Mode"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/terminal"
  url "https://github.com/femifleming/orca_seaflake/releases/download/v0.11.1/orca-seaflake-terminal-0.11.1.tgz"
  sha256 "2ab7368fac689dc232a138b90fb93509d3a152e154e5d50bee3b6979a84f331f"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orca-seaflake --version").strip
  end
end
