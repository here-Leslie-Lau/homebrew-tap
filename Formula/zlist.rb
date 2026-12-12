class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.24/zl-aarch64-macos-none.tar.gz"
      sha256 "054c103cf295090d8e4142c627abc952bff2ac1d1a3d308bea58e73c60982fcd"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.24/zl-x86_64-macos-none.tar.gz"
      sha256 "df931fbed3f86d29e2b7f4ef259e42d6419116fef161310e30ea059b231b3579"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.24/zl-aarch64-linux-gnu.tar.gz"
      sha256 "739ea37a5c77add896d8ec8aa2b1009bdb16db2aac1963a9dfb6912a22f4b220"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.24/zl-x86_64-linux-gnu.tar.gz"
      sha256 "d436fbb2bab8a01ddd189b7b8f5a78567c9ceadac591657b6281f2f97e432a97"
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
