cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.46.0"
  sha256 arm:   "c360a4ebd11bafc17c2355e7448e83fc28608001ed6501b7f3436e7664a2cfbe",
         intel: "cf934b44bcc7b8969d13d593c31da88daed2e746e857ebc926d8de85ab7bf596"

  url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"
  name "Skills Manager"
  desc "AI Agent Skills Central Manager"
  homepage "https://github.com/xingkongliang/skills-manager"

  app "skills-manager.app", target: "skills-manager.app"
  binary "skills-manager.app/Contents/MacOS/skills-manager-cli"
end
