cask "diffacto" do
  version "1.4.1"
  sha256 "8c6af6aac274b9c70f5ac51e9cd0f17bd76c0b937991b7816365e035d422edf8"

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
