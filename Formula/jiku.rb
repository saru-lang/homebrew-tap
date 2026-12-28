class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.1/jiku-0.1.1-macos-arm64.tar.gz"
      sha256 "026874e86c7a1a6e8a7e1e87863cd58065ddbef91cfddf4ef0c7b2cb79643f47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.1/jiku-0.1.1-linux-arm64.tar.gz"
      sha256 "f4185b3b5609b1c2b6c6821af201bf5a2434900a7534da7090f844ee7b3bb5be"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.1/jiku-0.1.1-linux-x86-64.tar.gz"
      sha256 "b41bf12bd154d8d2e20cc5bd2fc8a2de1673861424e2f7aab94ab5e9ec55b6b9"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
