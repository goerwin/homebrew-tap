cask "flyder" do
  version "0.3.3"
  sha256 "850da6b4ef58293ee12a77ebb773fb1c8f9a1df402f9cfcb157b6b7e94f87c13"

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
