cask "cc-writer" do
  version "0.1.2"
  sha256 "71654542fff5629af5ab0c3255771de52e88d0ea53378546e4264322f7f7de10"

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
