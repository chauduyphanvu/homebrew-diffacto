class Diffacto < Formula
  desc "Compare files, folders, media, data and more"
  homepage "https://diffacto.com/"
  url "https://downloads.diffacto.com/diffacto-1.3.0-macos-arm64.tar.gz"
  version "1.3.0"
  sha256 "fe065538c009349d772530d6508f4ce4c40ea2456cdcfb15fd784f08aa8a57ac"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://downloads.diffacto.com/diffacto-1.3.0-linux-x64.tar.gz"
      sha256 "688a9ffc6c87081222d384f8ae4815d483c9304bdd84fce20e936b159aa45f5a"
    end
    on_arm do
      url "https://downloads.diffacto.com/diffacto-1.3.0-linux-arm64.tar.gz"
      sha256 "2fe9a4ab3ece4845afb1e51d3c0f6ec21899e987292828943fa03c3508d9d3c4"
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
