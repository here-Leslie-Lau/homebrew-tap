class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.23/zl-aarch64-macos-none.tar.gz"
      sha256 "4dea63ee8f85f83de2a0ba6d426321034b56f982cd7681689a3f0c9a97e7880c"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.23/zl-x86_64-macos-none.tar.gz"
      sha256 "54168932c2fb3832e77e1dc3a891b9347d6b17f7ed171e0a9d7c0c6fb458210f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.23/zl-aarch64-linux-gnu.tar.gz"
      sha256 "c58422e466eec3e4f35c60d41d4ee9449dc0efa6214ba9a14343ee80f095a156"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.23/zl-x86_64-linux-gnu.tar.gz"
      sha256 "2f688ccf118ba742c5007fd06f1e14060eeea7be7da228a17341c72864962857"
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
