cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.5"
  sha256 arm:   "c16d1a4d547e5aac90fdaee2b86cff92612e97f6bb81733d7e674d9cc90906d5",
         intel: "a30cd2957f5d0020330c1936300ccb6b2da827c72a61fb7cb7f6b0309b887ff5"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
