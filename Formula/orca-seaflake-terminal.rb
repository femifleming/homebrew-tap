class OrcaSeaflakeTerminal < Formula
  desc "Orca Seaflake live-coding grid sequencer for the terminal, with Song Mode"
  homepage "https://github.com/femifleming/orca_seaflake/tree/main/terminal"
  url "https://github.com/femifleming/orca_seaflake/releases/download/v0.12.1/orca-seaflake-terminal-0.12.1.tgz"
  sha256 "897582ba98d961048f6e30689de9f9afe661204c30d10773604cc0d283bfc9a6"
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
