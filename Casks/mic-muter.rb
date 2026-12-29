cask "mic-muter" do
  version "1.4.0"
  sha256 "3fe4a9ace65599689f6f75f1e8d7658575af9fabdaace157c907b98070a73d70"

  url "https://github.com/goerwin/mic-muter/releases/download/v#{version}/MicMuter-#{version}.dmg"
  name "Mic Muter"
  desc "Menu bar app that mutes the microphone for every app at once"
  homepage "https://github.com/goerwin/mic-muter"

  auto_updates true
  depends_on macos: :sonoma

  app "Mic Muter.app"

  uninstall quit: "com.goerwin.MicMuter"

  zap trash: [
    "~/Library/Caches/com.goerwin.MicMuter",
    "~/Library/HTTPStorages/com.goerwin.MicMuter",
    "~/Library/HTTPStorages/com.goerwin.MicMuter.binarycookies",
    "~/Library/Preferences/com.goerwin.MicMuter.plist",
  ]

  caveats <<~EOS
    Mic Muter isn't notarized by Apple, so macOS blocks its first launch.
    To allow it, open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
