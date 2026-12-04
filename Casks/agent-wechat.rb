cask "agent-wechat" do
  version "3.10.0"
  sha256 "12bc9630361397d7bb8913ef0d758f3186a9db9e90e1b6aa3e8f5a8839483ba6"

  url "https://github.com/thisnick/agent-wechat/releases/download/v#{version}/AgentWechat-v#{version}-macos-arm64.dmg"
  name "Agent WeChat"
  desc "Native WeChat client for desktop, CLI, and AI agents"
  homepage "https://github.com/thisnick/agent-wechat"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "AgentWechat.app"
  binary "AgentWechat.app/Contents/MacOS/wx"

  uninstall quit: "io.github.thisnick.agent-wechat"

  zap trash: [
    "~/.config/agent-wechat",
    "~/.local/share/agent-wechat",
    "~/Library/Application Support/io.github.thisnick.agent-wechat",
    "~/Library/Caches/io.github.thisnick.agent-wechat",
    "~/Library/Preferences/io.github.thisnick.agent-wechat.plist",
    "~/Library/Saved Application State/io.github.thisnick.agent-wechat.savedState",
  ]
end
