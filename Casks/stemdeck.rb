cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.23.2"
  sha256 arm:   "de8b71cd09a9240c3c528b474b8737911e2c855c4587ff5bdd68b0da2f5aa2cd",
         intel: "5fffb4185059880b5bdaeb14fcd2c5cd52a9c164e438b64bc7e8b69fbe3f5f9d"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
