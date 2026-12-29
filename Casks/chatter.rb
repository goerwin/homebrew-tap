cask "chatter" do
  version "2.1.0"
  sha256 "bb77ebc77af357c041001fce62afb423a0663bd1dbb875d4f34d0ae4bf588151"

  url "https://github.com/goerwin/chatter/releases/download/v#{version}/Chatter-#{version}.dmg"
  name "Chatter"
  desc "Native chat for quick questions to Claude, ChatGPT and local models"
  homepage "https://github.com/goerwin/chatter"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Chatter.app"

  uninstall quit: "com.goerwin.Chatter"

  zap trash: [
    "~/.config/chatter",
    "~/Library/Application Support/Chatter",
    "~/Library/Caches/com.goerwin.Chatter",
    "~/Library/HTTPStorages/com.goerwin.Chatter",
    "~/Library/Preferences/com.goerwin.Chatter.plist",
    "~/Library/WebKit/com.goerwin.Chatter",
  ]

  caveats <<~EOS
    Chatter isn't notarized by Apple, so macOS blocks its first launch.
    To allow it, open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
