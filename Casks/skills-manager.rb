cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.51.0"
  sha256 arm:   "fecca42a3b8796e5e81eec3423a7dd6d8a2d58ad05e3b92ead2592abf768e4a3",
         intel: "b165a94ef791051ace60338a83304715a166d4786b9303f7230a0c7fdc46c3d0"

  url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"
  name "Skills Manager"
  desc "AI Agent Skills Central Manager"
  homepage "https://github.com/xingkongliang/skills-manager"

  app "skills-manager.app", target: "skills-manager.app"
  binary "skills-manager.app/Contents/MacOS/skills-manager-cli"
end
