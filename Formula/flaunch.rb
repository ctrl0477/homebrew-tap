class Flaunch < Formula
  desc "Lightweight macOS CLI for toggling any app as a floating Quake-style window"
  homepage "https://github.com/ctrl0477/flaunch"
  url "https://github.com/ctrl0477/flaunch/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "e8a3b26166017d4712625ed99cf1da901f4ddcd3cc98d01a938ec0b0977c3b51"
  head "https://github.com/ctrl0477/flaunch.git", branch: "main"

  depends_on :macos

  def install
    system "make"
    bin.install "flaunch"
  end

  def caveats
    <<~EOS
      Grant Accessibility permission to your terminal or hotkey daemon (e.g. skhd) in:
        System Settings -> Privacy & Security -> Accessibility
    EOS
  end

  test do
    assert_match "Usage: flaunch", shell_output("#{bin}/flaunch --help")
  end
end
