cask "diffacto" do
  version "1.3.0"
  sha256 "4dd32e14ff4e8cdf046a7218caef4700a4ef49a702b4f9ab0665ff2870c1a1aa"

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
