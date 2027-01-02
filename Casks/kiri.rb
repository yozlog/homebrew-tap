cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "03dd795f33f4081b4a79117e33546ddc61e770824d32e424dca02300b856e67a",
         intel: "9b5ede28f9be4e752b75ed68422f49144f80b9b11b3361c1b22d382ba7cedbc2"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Lightweight container runtime compatible with Docker tooling"
  homepage "https://github.com/libracoder/kiri"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
end
