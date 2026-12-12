cask "diffacto" do
  version "1.4.0"
  sha256 "052262d93e3bfafa307adb3cb2fac867306e4783738814d637a838783990c431"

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
