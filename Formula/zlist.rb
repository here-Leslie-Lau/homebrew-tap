class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.18/zl-aarch64-macos-none.tar.gz"
      sha256 "770b20814e9c941c8f9c1991fd1c3e063f51ee87ac483f458e20c3482624e749"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.18/zl-x86_64-macos-none.tar.gz"
      sha256 "b118a74c9b492d502fb0b67a395e149ed1884b7b0cd4b1995061fc3870c30f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.18/zl-aarch64-linux-gnu.tar.gz"
      sha256 "20dc8141eba7db11c657d1305ff796db33c5e64fbf48a42f6418ed0f1e868df1"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.18/zl-x86_64-linux-gnu.tar.gz"
      sha256 "d8c3da27648b6a90f526b839f64954a673a7c1cead398093f12c7c7cd2b17b56"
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
