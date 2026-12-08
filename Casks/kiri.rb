cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.2"
  sha256 arm:   "7286fa1f1c0634099e5681ce9b04f0ba61bc599a923c0c44c90edd8df7527a77",
         intel: "637fbe519ace873b9c36baaae4c52cd570216be0a8adaa400024a41e85837aed"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Lightweight container runtime compatible with Docker tooling"
  homepage "https://github.com/libracoder/kiri"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
end
