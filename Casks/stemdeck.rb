cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.6"
  sha256 arm:   "4783b12edd495b9f3c6f9ba30c15e4610fc82421c63964b49e70fb4a7699d171",
         intel: "6e6d9e98491d574dbab82944a12aa9637202bcf8850f174f3d328d12a8dfac7c"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
