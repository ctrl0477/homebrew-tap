class Yabi < Formula
  desc "Streamlined tiling window manager for Apple Silicon Macs (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v10.3.1/yabi-v10.3.1.tar.gz"
  sha256 "375cd5c7055ed14976b363d7b76ac6c958c6396ce7b776343776b67bda2f9594"
  license "MIT"
  head "https://github.com/ctrl0477/yabi.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    system "make", "install" if build.head?

    bin.install "bin/yabi"
    man1.install "doc/yabi.1"
  end

  def caveats
    <<~EOS
      To start yabi as a launchd service:
        yabi --start-service

      yabi needs permission to control all apps. On macOS 27.3 and later, open
        System Settings > Privacy & Security > System & App Protection Override
      click +, add the path printed by `realpath "$(which yabi)"`, and allow it
      to control all apps. On older macOS, use the Accessibility list instead.
      After each upgrade, remove the old yabi entry and add the new one.
      See https://github.com/ctrl0477/yabi#permissions

      Logs are written to:
        /tmp/yabi_$USER.out.log
        /tmp/yabi_$USER.err.log
    EOS
  end

  test do
    assert_match "yabi-v", shell_output("#{bin}/yabi --version")
  end
end
