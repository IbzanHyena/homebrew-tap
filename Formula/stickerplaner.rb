class Stickerplaner < Formula
  desc "Crop images to their content and resize them into 512px stickers"
  homepage "https://github.com/IbzanHyena/StickerPlaner"
  # Linux x86_64 build; the macOS builds are chosen in `on_macos` below.
  url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.0/StickerPlaner-v1.0.0-linux-x64.tar.gz"
  sha256 "558e7595e21a72ebdc2022b44e542c5452fb92d35aa16517e257add22af5c5f2"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.0/StickerPlaner-v1.0.0-osx-arm64.tar.gz"
      sha256 "3fd6b5f0e5f3f3b40541dd97e02a1afd7651daf3a63b01db4f99f86dd2d672b3"
    end
    on_intel do
      url "https://github.com/IbzanHyena/StickerPlaner/releases/download/v1.0.0/StickerPlaner-v1.0.0-osx-x64.tar.gz"
      sha256 "674274c24a25b6ac19bd9ced5384177871ef464d72507a67473e218fed3922eb"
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
