cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.2"
  sha256 arm:   "019c88e64e32c7e40c6d2ce39f71f5650d52b0cac775aad82bb9df407948a84b",
         intel: "64801cdf3836a06ca56d79057dad39a6f3cd477a85e8642845a10f20962f98d0"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
