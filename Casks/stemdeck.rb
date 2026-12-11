cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.1"
  sha256 arm:   "1149e773730e82d6b520138099a25f64c68398141e86bc70574534860833c0f4",
         intel: "f05432b7359a0aab152181a5fa62ce720ba5172d9af707512120b97d22c8add3"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
