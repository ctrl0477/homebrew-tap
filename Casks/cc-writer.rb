cask "cc-writer" do
  version "0.2.0"
  sha256 "ff02156580d3eac68fb162822ea7b9f24cb2a3e47ffaff019781b11b5f1dd86d"

  url "https://github.com/ctrl0477/cc-writer/releases/download/v#{version}/CC-Writer-#{version}-arm64.zip"
  name "CC Writer"
  desc "Distraction-free, Vim-first Markdown writing app for Apple Silicon macOS"
  homepage "https://github.com/ctrl0477/cc-writer"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CC Writer.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/CC Writer.app"]
    run "/usr/bin/codesign",
        args: ["--force", "--deep", "--sign", "-", "{{appdir}}/CC Writer.app"]
  end

  zap trash: [
    "~/Library/Application Support/cc-writer",
    "~/Library/Preferences/com.ccwriter.app.plist",
  ]
end
