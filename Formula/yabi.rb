class Yabi < Formula
  desc "Streamlined tiling window manager for Apple Silicon Macs (fork of yabai)"
  homepage "https://github.com/ctrl0477/yabi"
  url "https://github.com/ctrl0477/yabi/releases/download/v10.2.4/yabi-v10.2.4.tar.gz"
  sha256 "b29e9877f37d8e2e424542944970c9743ff4a13199345fdb5e22054868b652b9"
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
