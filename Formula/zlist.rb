class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.20/zl-aarch64-macos-none.tar.gz"
      sha256 "247d4a323aab920b31eab47abdb400ba8a28bc0935b8b749a91a113aa4d22bff"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.20/zl-x86_64-macos-none.tar.gz"
      sha256 "ced0475fce151baf6d82fec99e764a904a9106468e17703cd2daabeb63b2c965"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.20/zl-aarch64-linux-gnu.tar.gz"
      sha256 "b72124c172b0b0636eda0b284470f8763ac8d0c339119e9b07456550a4df9127"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.20/zl-x86_64-linux-gnu.tar.gz"
      sha256 "25d8c2e6131e422207a186c5a536c4be68c89f188d5b353e47c15be2ce04060b"
    end
  end

  def install
    # Release archives contain one target-suffixed binary, e.g. zl-aarch64-macos-none.
    bin.install Dir["zl-*"].first => "zl"
  end

  test do
    # Exercise the real listing path instead of only checking --help.
    (testpath/"sample.txt").write("")
    assert_match "sample.txt", shell_output("#{bin}/zl --pure #{testpath}")
  end
end
