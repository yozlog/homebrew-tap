cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "6e0b0908fcb4b3601c174d0f90b9a5d634fe8ca10cd41f544c80bccd3d013846",
         intel: "ce7d8ff494323f8bdc15beba72dc2d3aa66448627cc2b832b2d7346f7b2d06d4"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Lightweight container runtime compatible with Docker tooling"
  homepage "https://github.com/libracoder/kiri"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
end
