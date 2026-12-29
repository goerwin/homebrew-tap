cask "flyder" do
  version "0.3.2"
  sha256 "df07c20d773cce8d842fcf68d67641e612cc65e583409e8c475e13b30660efa0"

  url "https://github.com/goerwin/flyder/releases/download/v#{version}/Flyder-#{version}.dmg"
  name "Flyder"
  desc "Fast, native editor for Markdown and text"
  homepage "https://github.com/goerwin/flyder"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Flyder.app"
  binary "#{appdir}/Flyder.app/Contents/MacOS/flyder-cli", target: "flyder"

  uninstall quit: "com.goerwin.Flyder"

  zap trash: [
    "~/.config/flyder",
    "~/Library/Application Support/Flyder",
    "~/Library/Caches/com.goerwin.Flyder",
    "~/Library/HTTPStorages/com.goerwin.Flyder",
    "~/Library/HTTPStorages/com.goerwin.Flyder.binarycookies",
    "~/Library/Preferences/com.goerwin.Flyder.plist",
  ]

  caveats <<~EOS
    Flyder isn't notarized by Apple, so macOS blocks its first launch.
    To allow it, open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
