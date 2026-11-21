class Diffacto < Formula
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"
  url "https://downloads.diffacto.com/diffacto-1.2.0-macos-arm64.tar.gz"
  version "1.2.0"
  sha256 "e6043ec717dd27e73afa4bfad1131e337095a7cbe7f724bf0e2f8266c0bed679"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://downloads.diffacto.com/diffacto-1.2.0-linux-x64.tar.gz"
      sha256 "5015781d195c2db26ebfb8c2902582f3b5d01cefbd98685cd691bbddcfe0aaa9"
    end
    on_arm do
      url "https://downloads.diffacto.com/diffacto-1.2.0-linux-arm64.tar.gz"
      sha256 "538d12bd249a15e72c1f86b8d4b35e2fd5f8343a1421878fb0bf2128d15f71ab"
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
