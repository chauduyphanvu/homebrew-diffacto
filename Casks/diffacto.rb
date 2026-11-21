cask "diffacto" do
  version "1.2.0"
  sha256 "4b5e8c111c663e66e9080d01d1d1ce2e5fff51909fbeaac69c60465265abb256"

  url "https://downloads.diffacto.com/Diffacto-#{version}.dmg"
  name "Diffacto"
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Diffacto.app"
  binary "#{appdir}/Diffacto.app/Contents/Resources/bin/diffacto"
end
