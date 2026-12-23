cask "kiri" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.4"
  sha256 arm:   "58d78bf6812a1513d78989d3e9ec1815bcf248fdbbbd20fed7cdc4d2ae4be193",
         intel: "efcf4f030eb16b19ec91051e150bc9d7e1e76fed7c03f6825da2824207d434e9"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-#{arch}.dmg"
  name "Kiri"
  desc "Lightweight container runtime compatible with Docker tooling"
  homepage "https://github.com/libracoder/kiri"

  auto_updates true
  depends_on macos: :sonoma

  app "Kiri.app"
end
