cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.48.0"
  sha256 arm:   "2927f9cf20e760e1f5734cb80a0b4884c25d904143f3d9dbc378feaf858cbc3f",
         intel: "ec77d0835b65bbbea2d77fa8619b86bd725535b414736977bdd954872af12904"

  url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"
  name "Skills Manager"
  desc "AI Agent Skills Central Manager"
  homepage "https://github.com/xingkongliang/skills-manager"

  app "skills-manager.app", target: "skills-manager.app"
  binary "skills-manager.app/Contents/MacOS/skills-manager-cli"
end
