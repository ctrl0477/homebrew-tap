class Yabi < Formula
  desc "Streamlined tiling window manager for Apple Silicon Macs (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v10.0.0/yabai-v10.0.0.tar.gz"
  sha256 "3e078acebdfba8a259fc6aa0a3596e3b1fd9e58d4eff799e776b59f0178cc281"
  license "MIT"
  head "https://github.com/ctrl0477/yabi.git", branch: "main"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    system "make", "install" if build.head?

    bin.install "bin/yabai"
    man1.install "doc/yabai.1"
  end

  def caveats
    <<~EOS
      yabi installs the `yabai` binary and CLI (Apple Silicon, macOS 15+).

      To start yabai as a launchd service:
        yabai --start-service

      Logs are written to:
        /tmp/yabai_$USER.out.log
        /tmp/yabai_$USER.err.log
    EOS
  end

  test do
    assert_match "yabai-v", shell_output("#{bin}/yabai --version")
  end
end
