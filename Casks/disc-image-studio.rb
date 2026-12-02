cask "disc-image-studio" do
  arch arm: "arm64", intel: "x64"

  version "1.8.0"
  sha256 arm:   "d8055940fdf7f674d0bb1f86a43530e3ac68aa4f7198c5d7e45048f03386a6ae",
         intel: "2dea0f23937b88c2fb50f9644ae4cbbff84db513b7ad74da41a9bda15542c26a"

  url "https://github.com/JiaFeiMiao-K-Cat/DiscImageStudio/releases/download/v#{version}/DiscImageStudio-CLI-v#{version}-osx-#{arch}.tar.gz"
  name "Disc Image Studio"
  desc "Create visible disc-surface images and optical disc images"
  homepage "https://github.com/JiaFeiMiao-K-Cat/DiscImageStudio"

  depends_on :macos

  binary "disc-image-studio"
end
