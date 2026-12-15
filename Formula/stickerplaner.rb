class Stickerplaner < Formula
  desc "Crop images to their content and resize them into 512px stickers"
  homepage "https://github.com/IbzanHyena/StickerPlaner"
  # Linux x86_64 build; the macOS builds are chosen in `on_macos` below.
  url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.1/StickerPlaner-v1.0.1-linux-x64.tar.gz"
  sha256 "8dbb0e51d785883a8e49e9a5ed7ddff09a6f0122904761d960b46b6ca9e7450a"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.1/StickerPlaner-v1.0.1-osx-arm64.tar.gz"
      sha256 "b93c2932ca6ce9dbf1a65616f2d0b6190c55c690f97d10320091aaba48191f4c"
    end
    on_intel do
      url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.1/StickerPlaner-v1.0.1-osx-x64.tar.gz"
      sha256 "e332529fb77761fdd748fbcdf088b566acef197785196eeeaf734c4874b0d879"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    # Self-contained .NET publish output: the apphost needs its runtime files beside it.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"StickerPlaner"
  end

  test do
    cp test_fixtures("test.png"), testpath
    system bin/"StickerPlaner", testpath/"test.png"
    assert_path_exists testpath/"StickerPlaner/test.png"
  end
end
