class Diffacto < Formula
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"
  url "https://downloads.diffacto.com/diffacto-1.2.1-macos-arm64.tar.gz"
  version "1.2.1"
  sha256 "9536f2a13c24e98e708ef534eb9fe6806d37a0655237864cff55877102cac194"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://downloads.diffacto.com/diffacto-1.2.1-linux-x64.tar.gz"
      sha256 "3fba0f07baa4a17c4528969d40a10d455cae49f4bb8da97ec20758d14dbd268e"
    end
    on_arm do
      url "https://downloads.diffacto.com/diffacto-1.2.1-linux-arm64.tar.gz"
      sha256 "aa1421c96dd80e7ca6832e7780cbe910e29203354c595b7a1d1efdb76b4ba141"
    end
  end

  def install
    bin.install "diffacto"
    (share/"diffacto").install "NOTICES.txt"
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      diffacto for Linux is built for Ubuntu 24.04 and links its FFmpeg:
        sudo apt-get install libavcodec60 libavformat60 libavutil58
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diffacto --version")
  end
end
