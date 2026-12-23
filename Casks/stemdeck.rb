cask "stemdeck" do
  arch arm: "arm64", intel: "x64"

  version "0.23.0"
  sha256 arm:   "05c6336741e97e76b92b562d87fa11000b946565bceca703240a57a2537a686d",
         intel: "d79aae963046e79275b39394d7cb642b7be863f9929549105515d970863d259a"

  url "https://github.com/stemdeckapp/stemdeck/releases/download/v#{version}/StemDeck-macOS-#{arch}.dmg"
  name "StemDeck"
  desc "Audio stem extraction platform with a multitrack mixer"
  homepage "https://github.com/stemdeckapp/stemdeck"

  app "StemDeck.app"
end
