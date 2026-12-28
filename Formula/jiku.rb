class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.3.0/jiku-0.3.0-macos-arm64.tar.gz"
      sha256 "bb2a68d45c5f5b31739765500141c8468acd7ae770688aac7a931e4f540f1cfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.3.0/jiku-0.3.0-linux-arm64.tar.gz"
      sha256 "21136e863502e530cbaacde7e983a395c013666941587049739e32c21b6f0406"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.3.0/jiku-0.3.0-linux-x86-64.tar.gz"
      sha256 "7949aa9995dab83c089d83d50a780085b4a7a542d65beb2ddf36096e40a87b55"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
