class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.22/zl-aarch64-macos-none.tar.gz"
      sha256 "1a69259ce6be9e5e1d3d2f703283662ec02272e1805163aab21cfc16370a2305"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.22/zl-x86_64-macos-none.tar.gz"
      sha256 "b22ecac77397934a11ebe14666c245fbc75403e9e8e18780846e36ee15f6a3ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.22/zl-aarch64-linux-gnu.tar.gz"
      sha256 "1190324d0fe0e79beae98153ac68758847ae7d96bb679395ccfe1a3fb19a6154"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.22/zl-x86_64-linux-gnu.tar.gz"
      sha256 "52544996ee522e0242d2963601dec7e9ede9f6555f1767fdf7760c3ea53bb88f"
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
