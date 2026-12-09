cask "cc-writer" do
  version "0.1.1"
  sha256 "603f0f5784223c5db63620a8d2dcb9301e769552e68bca481fa1db9dc37e83f4"

  url "https://github.com/ctrl0477/cc-writer/releases/download/v#{version}/CC-Writer-#{version}-arm64.zip"
  name "CC Writer"
  desc "Distraction-free, Vim-first Markdown writing app for Apple Silicon macOS"
  homepage "https://github.com/ctrl0477/cc-writer"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "CC Writer.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/CC Writer.app"]
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/CC Writer.app"]
  end

  zap trash: [
    "~/Library/Application Support/cc-writer",
    "~/Library/Preferences/com.ccwriter.app.plist",
  ]
end
