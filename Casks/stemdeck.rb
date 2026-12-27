cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.23.1"
  sha256 arm:   "141d4f027be91692c19f6fade1d33dfac2ebda940f629969b3a1ff13bd11aade",
         intel: "d9409ed676d737c219703e8dac52b0d39296699e93d888034c9461291c1b79de"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
