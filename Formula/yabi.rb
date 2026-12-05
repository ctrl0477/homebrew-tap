class Yabi < Formula
  desc "Tiling window manager for macOS (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v7.1.27/yabai-v7.1.27.tar.gz"
  sha256 "6374f42de440fe6a2c8741d254a2c3711ca477aafefb75105ed27276c11ce27d"
  license "MIT"
  head "https://github.com/ctrl0477/yabi.git", branch: "main"

  depends_on :macos

  def install
    system "make", "install" if build.head?

    bin.install "bin/yabai"
    man1.install "doc/yabai.1"
  end

  def caveats
    <<~EOS
      yabi installs the `yabai` binary as a drop-in replacement for upstream yabai.

      To start yabai as a launchd service:
        yabai --start-service

      Logs are written to:
        /tmp/yabai_$USER.out.log
        /tmp/yabai_$USER.err.log

      If you use the scripting addition, remember to update your sudoers file:
        sudo visudo -f /private/etc/sudoers.d/yabai
    EOS
  end

  test do
    assert_match "yabai-v", shell_output("#{bin}/yabai --version")
  end
end
