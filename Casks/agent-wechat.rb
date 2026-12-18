cask "agent-wechat" do
  version "4.11.0"
  sha256 "d086c8e3a7c9455df7d53d49a9de3602e28f7d4cddb8a38b770e7ef7762d4d09"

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
