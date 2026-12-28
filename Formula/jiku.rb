class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.6.0/jiku-0.6.0-macos-arm64.tar.gz"
      sha256 "df6754738f28b218c6e14d4292422e6db44e2a5707277c935787bdf581669bdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.6.0/jiku-0.6.0-linux-arm64.tar.gz"
      sha256 "b06a5a28712f011c1589f40a578c7f050df9e25aa6eaf2fa5780d6660526349a"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.6.0/jiku-0.6.0-linux-x86-64.tar.gz"
      sha256 "848bd7bdff3c53988497ce95b4cbb762c50b2e40a673d93fbae16a6bd3b36f65"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
