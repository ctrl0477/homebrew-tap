class Skhd < Formula
  desc "Simple hotkey daemon for macOS (fork of skhd for macOS 27.3+)"
  homepage "https://github.com/ctrl0477/skhd"
  url "https://github.com/ctrl0477/skhd/releases/download/v0.3.11/skhd-v0.3.11.tar.gz"
  sha256 "afc82d92b83ebd040bae1f181aed444fd40980664a5954653c590537e252c7f3"
  license "MIT"
  head "https://github.com/ctrl0477/skhd.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    system "make", "install" if build.head?

    bin.install "bin/skhd"
    (pkgshare/"examples").install Dir["examples/*"]
  end

  def caveats
    <<~EOS
      To start skhd as a launchd service:
        skhd --start-service

      skhd needs permission to control all apps. On macOS 27.3 and later, open
        System Settings > Privacy & Security > System & App Protection Override
      click +, add the path printed by `realpath "$(which skhd)"`, and allow it
      to control all apps. On older macOS, use the Accessibility list instead.
      skhd waits and starts by itself once access is granted.
      After each upgrade, remove the old skhd entry and add the new one.
      See https://github.com/ctrl0477/skhd#permissions

      The launchd service is com.ctrl0477.skhd. If you used the original skhd,
      stop and remove its service first.

      Logs are written to:
        /tmp/skhd_$USER.out.log
        /tmp/skhd_$USER.err.log
    EOS
  end

  test do
    assert_match "skhd-v", shell_output("#{bin}/skhd --version")
  end
end
