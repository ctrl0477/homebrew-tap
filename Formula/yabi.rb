class Yabi < Formula
  desc "Tiling window manager for macOS (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v7.1.29/yabai-v7.1.29.tar.gz"
  sha256 "93b3b87459859bc6088e634f935af3b023902abef0e7a650debb920bd720c353"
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
