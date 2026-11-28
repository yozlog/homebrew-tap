cask "oh-my-music" do
  version "1.0"
  sha256 "ae2ad0e1d10f3960b799673825c267e656bb747a5aabc315c9354ce955c50e70"

  url "https://tntlabs.kr/downloads/OhMyMusic-#{version}.dmg"
  name "Oh My Music"
  desc "Displays the key and BPM of currently playing music in the menu bar"
  homepage "https://tntlabs.kr/shop/oh-my-music"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Oh My Music.app"

  uninstall quit: "kr.tntlabs.ohmymusic"

  zap trash: [
    "~/Library/Caches/kr.tntlabs.ohmymusic",
    "~/Library/Preferences/kr.tntlabs.ohmymusic.plist",
    "~/Library/Saved Application State/kr.tntlabs.ohmymusic.savedState",
  ]

  caveats <<~EOS
    Oh My Music requires macOS 14.4 or later.
  EOS
end
