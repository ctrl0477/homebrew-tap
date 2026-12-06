class Flaunch < Formula
  desc "Lightweight macOS CLI for toggling any app as a floating Quake-style window"
  homepage "https://github.com/ctrl0477/flaunch"
  url "https://github.com/ctrl0477/flaunch/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "58f2f372ad8dd4f05bfaa85b64deaa9f853e8418e4afcfc19c874a51eae4824e"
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
