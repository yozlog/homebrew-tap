cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "efa89acd6fa0223b417a23d36e86eaa3f03c32f5ec348b15ab9a0ac703ef1282",
         intel: "3e5edd4b944a5de487cdecf3c3900e5c072e4744a58cb121817aeb9b6953e03d"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Lightweight container runtime compatible with Docker tooling"
  homepage "https://github.com/libracoder/kiri"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
end
