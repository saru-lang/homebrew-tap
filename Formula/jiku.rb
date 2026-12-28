class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.0/jiku-0.4.0-macos-arm64.tar.gz"
      sha256 "a251606137ba34ada69fbbe0e2184003a91c81f057837b066afb9f2d5a38d245"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.0/jiku-0.4.0-linux-arm64.tar.gz"
      sha256 "8355d2c75e421e3e052197c1ae920550cda55d04b986e2522f843222f5d7e936"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.0/jiku-0.4.0-linux-x86-64.tar.gz"
      sha256 "f041efa8fad7dc9dab79af87fd7a74f8e79369f0de1322762933c95631277776"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
