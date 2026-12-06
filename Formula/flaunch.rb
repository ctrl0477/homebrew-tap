class Flaunch < Formula
  desc "Lightweight macOS CLI for toggling any app as a floating Quake-style window"
  homepage "https://github.com/ctrl0477/flaunch"
  url "https://github.com/ctrl0477/flaunch/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "b63182981bab58b48a66cee624d9939c05fdcfbdbc10e44a8fe81c2aa4ea69e6"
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
