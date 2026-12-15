class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.26/zl-aarch64-macos-none.tar.gz"
      sha256 "cd3a6c59a62eb70ada6a7c5404109d21ee1ea9e639f44ff4de36be3964224a22"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.26/zl-x86_64-macos-none.tar.gz"
      sha256 "7753e96e446d719b3011e425e22d10d93ea3c07b21eda48c632a731946219058"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.26/zl-aarch64-linux-gnu.tar.gz"
      sha256 "b728f8ac0d7cabe958c0a8272a69e5bcd78e5c9c34625cbbcaffc3ced3f3414c"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.26/zl-x86_64-linux-gnu.tar.gz"
      sha256 "4982242ecf3b58a4727a87e21a9284a829972e239a46056ca5f720cf752ee6f8"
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
