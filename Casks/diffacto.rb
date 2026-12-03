cask "diffacto" do
  version "1.2.1"
  sha256 "f6a74de866caad2c8c61f83df1ccc40700540a861647be68a1c7355aa1251fb0"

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
