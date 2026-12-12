class Diffacto < Formula
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"
  url "https://downloads.diffacto.com/diffacto-1.4.0-macos-arm64.tar.gz"
  version "1.4.0"
  sha256 "bbea2de86d79e7622088b8315e5a144b9b240e58a88116e4ab7936a06a1c4b24"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://downloads.diffacto.com/diffacto-1.4.0-linux-x64.tar.gz"
      sha256 "c7b9a05c047c0933da974127b7e8aeffd5bca97854068650502351844ef47d3e"
    end
    on_arm do
      url "https://downloads.diffacto.com/diffacto-1.4.0-linux-arm64.tar.gz"
      sha256 "090d8fee4f5ee2a43b3f7517c827d206156fd827b5cf145dd992e33c28db791e"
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
