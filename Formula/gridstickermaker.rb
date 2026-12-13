class Gridstickermaker < Formula
  desc "Slice an image into a grid of Telegram stickers"
  homepage "https://github.com/IbzanHyena/GridStickerMaker"
  # Linux x86_64 build; the macOS builds are chosen in `on_macos` below.
  url "https://github.com/IbzanHyena/GridStickerMaker/releases/download/v2.0.2/GridStickerMaker-v2.0.2-linux-x64.tar.gz"
  sha256 "b9f680ca41f1d92ef9f45e76dd12a34fd2517d02420e79f1274ded9f269d1d37"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/IbzanHyena/GridStickerMaker/releases/download/v2.0.2/GridStickerMaker-v2.0.2-osx-arm64.tar.gz"
      sha256 "9d3af09c76d8c6b331bef7cfc41ed1b511269d0b14eac6fafbd71ab49f0517bf"
    end
    on_intel do
      url "https://github.com/IbzanHyena/GridStickerMaker/releases/download/v2.0.2/GridStickerMaker-v2.0.2-osx-x64.tar.gz"
      sha256 "9e94f78eb0cd34924b991197f0c5439bacc59d8319c01c253a67e3389541dc2b"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "GridStickerMaker"
  end

  test do
    cp test_fixtures("test.png"), testpath
    system bin/"GridStickerMaker", "--input", testpath/"test.png", "--output", testpath/"out",
                                   "--gridwidth", "2", "--gridheight", "2"
    (1..4).each { |n| assert_path_exists testpath/"out/#{n}.webp" }
  end
end
