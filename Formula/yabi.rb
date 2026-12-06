class Yabi < Formula
  desc "Streamlined tiling window manager for Apple Silicon Macs (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v10.0.3/yabi-v10.0.3.tar.gz"
  sha256 "9341135a5fb27bf0d5895b316c1929b41a2a390a0a6b06c2c6692694cdaf0100"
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

      Logs are written to:
        /tmp/yabi_$USER.out.log
        /tmp/yabi_$USER.err.log
    EOS
  end

  test do
    assert_match "yabi-v", shell_output("#{bin}/yabi --version")
  end
end
