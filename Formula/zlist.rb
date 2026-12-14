class Zlist < Formula
  desc "Modern ls alternative written in Zig"
  homepage "https://github.com/here-Leslie-Lau/zlist"
  license "MIT"

  # Use the prebuilt release archive matching the user's platform.
  on_macos do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.25/zl-aarch64-macos-none.tar.gz"
      sha256 "543f17f6d848a6778f77c87e816e9b5452bf2cc556d10bc2764b52e8b7f02a59"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.25/zl-x86_64-macos-none.tar.gz"
      sha256 "622f0194ba72ab18629c6c3f2e3be028959c8102dde1bcc0364321a20856f0c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.25/zl-aarch64-linux-gnu.tar.gz"
      sha256 "c751c03ae58d5ded4a619eaed05d1b295eb0afc6cb168ea4f977a4bb58980a10"
    end

    on_intel do
      url "https://github.com/here-Leslie-Lau/zlist/releases/download/v0.1.25/zl-x86_64-linux-gnu.tar.gz"
      sha256 "efb1b55cf163d859376a5364366671bd7ac717c5422d7f5ef5cb2271a1dda988"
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
