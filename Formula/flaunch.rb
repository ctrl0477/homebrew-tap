class Flaunch < Formula
  desc "Lightweight macOS CLI for toggling any app as a floating Quake-style window"
  homepage "https://github.com/ctrl0477/flaunch"
  url "https://github.com/ctrl0477/flaunch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7d3dfb6f257a809c2b4d59f45097d0f7ca1bbe576287c8988457d69f7a2484cf"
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
