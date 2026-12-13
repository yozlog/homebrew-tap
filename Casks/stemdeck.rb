cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.22.3"
  sha256 arm:   "f1c46c648069308bd744c34a193e8ddf5480ccef1895488e05cd74f40c955a2b",
         intel: "d8eb2e2a92bbb105d02fc9b438688b9db1469551a95610f91ba738c1ed51b463"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
