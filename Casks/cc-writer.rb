cask "cc-writer" do
  version "0.1.4"
  sha256 "f79999579c457dd251a2104bffa7af57d331d0093832cf09c1f493354814b754"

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
