cask "agent-wechat" do
  version "4.18.0"
  sha256 "4135975bf3f8754b446693b2a2901768b373bfe766475cb5530dd2fb01ad9aa4"

  url "https://github.com/thisnick/agent-wechat/releases/download/v#{version}/AgentWechat-v#{version}-macos-arm64.dmg"
  name "Agent WeChat"
  desc "Native WeChat client for desktop, CLI, and AI agents"
  homepage "https://github.com/thisnick/agent-wechat"

  disable! date: "2026-12-31", because: "the developer paused the project and removed the release downloads"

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
