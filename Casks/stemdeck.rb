cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.0"
  sha256 arm:   "e7ba491c2c764ea36ad240c844c245438de8f1b01c23cb3a01b300b4920c5fc0",
         intel: "ec6bf2c49b36dc4dbfb8351ae0c60d54fb4ecb01858b3e21b81dcae1b9f47a1c"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
