cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.4"
  sha256 arm:   "5966f76fd169cad0df5b2be5c2a4c4c99ae8036b3849bf397d3516fd5ce0eabc",
         intel: "d81a6874d5aee2ae10b08cb53ec0dc4839b19c47781089265c36cb6cea1eb153"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
