cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.49.0"
  sha256 arm:   "eebdc6d16a6d2367c37b9d89234b3fc72fe7b856382f0fc70cc3c4a9f3a910c7",
         intel: "404e1ed581a954d26d378b82f652b45e6ae11b3a0b525386ce37d16824ae53f1"

  url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"
  name "Skills Manager"
  desc "AI Agent Skills Central Manager"
  homepage "https://github.com/xingkongliang/skills-manager"

  app "skills-manager.app", target: "skills-manager.app"
  binary "skills-manager.app/Contents/MacOS/skills-manager-cli"
end
