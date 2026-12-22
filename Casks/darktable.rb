cask "darktable" do
  arch arm: "arm64", intel: "x86_64"

  on_arm do
    on_sonoma do
      version "5.6.0"
      sha256 "49aec447e891ab481e436b4c0231fc3c8d0001aad220762ae8e765d3bda5d102"
    end
    on_sequoia :or_newer do
      version "5.8.0"
      sha256 "2f00950dfbd24a56048d642c4b1fa1c7a97c0209d28d9483f2a4c40332dd1cf6"
    end

    depends_on macos: :sonoma
  end
  on_intel do
    version "5.6.1"
    sha256 "ab09e11d548a7028f7bacc2bc4549a272c4e8d385be0e38ecc9e7943914abe61"

    depends_on macos: :sequoia
  end

  url "https://github.com/darktable-org/darktable/releases/download/release-#{version}/darktable-#{version}-#{arch}.dmg"
  name "darktable"
  desc "Photography workflow application and raw developer"
  homepage "https://www.darktable.org/"

  app "darktable.app"

  uninstall quit: "org.darktable"

  zap trash: [
    "~/.cache/darktable",
    "~/.config/darktable",
    "~/.local/share/darktable",
    "~/Library/Saved Application State/org.darktable.savedState",
  ]
end
