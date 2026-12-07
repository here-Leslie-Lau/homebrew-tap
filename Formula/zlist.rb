class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.19/zl-aarch64-macos-none.tar.gz"
      sha256 "292fe72bb127456ca854a47a9b7ff2b4f8645460575e3390f17a71e94c28e525"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.19/zl-x86_64-macos-none.tar.gz"
      sha256 "10e512b3e15f56dfb2f9350f8c066d2c125a075a00ab1a92cc22da5cec061ae7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.19/zl-aarch64-linux-gnu.tar.gz"
      sha256 "0896b49120cb41c2ea1ff026184eb499b8a282883c4e9fd0099ad7076c74aab3"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.19/zl-x86_64-linux-gnu.tar.gz"
      sha256 "09935082ccba8c4e7be42861e804521d96da035671263b373eff2e691b57bf14"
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
