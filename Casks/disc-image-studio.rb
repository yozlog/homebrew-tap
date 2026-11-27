cask "disc-image-studio" do
  arch arm: "arm64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "9a19a8f667c308854081ba3f9ed61853c408ad52df292c9dfd32bfc59a15f97b",
         intel: "3d39729cdfbf5c1918e29a869c3206151cf66bc0d44aa2cac818f8ea4d400acf"

  url "https://github.com/JiaFeiMiao-K-Cat/DiscImageStudio/releases/download/v#{version}/DiscImageStudio-CLI-v#{version}-osx-#{arch}.tar.gz"
  name "Disc Image Studio"
  desc "Create visible disc-surface images and optical disc images"
  homepage "https://github.com/JiaFeiMiao-K-Cat/DiscImageStudio"

  depends_on :macos

  binary "disc-image-studio"
end
