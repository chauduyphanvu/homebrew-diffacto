class Diffacto < Formula
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"
  url "https://downloads.diffacto.com/diffacto-1.4.1-macos-arm64.tar.gz"
  version "1.4.1"
  sha256 "3743e95b83c1695faf93c57469f759d8365273905f060f6a815c98daa4367e13"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://downloads.diffacto.com/diffacto-1.4.1-linux-x64.tar.gz"
      sha256 "43ab43780bdebe4b7bfe63b25690f23523f3a9cfe6dd50134343a8eef8f581c5"
    end
    on_arm do
      url "https://downloads.diffacto.com/diffacto-1.4.1-linux-arm64.tar.gz"
      sha256 "5be7042247155f5bba16b63c551272dc81e3733a02a9e3186f4dbb10940fe774"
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
