cask "cc-writer" do
  version "0.1.0"
  sha256 "8b660661d66425c9eb421a63f9759108c812e88b4325bd792e0897b1c52224c5"

  url "https://github.com/ctrl0477/cc-writer/releases/download/v#{version}/CC-Writer-#{version}-arm64.zip"
  name "CC Writer"
  desc "Distraction-free, Vim-first Markdown writing app for Apple Silicon macOS"
  homepage "https://github.com/ctrl0477/cc-writer"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "CC Writer.app"

  zap trash: [
    "~/Library/Application Support/cc-writer",
    "~/Library/Preferences/com.ccwriter.app.plist",
  ]
end
