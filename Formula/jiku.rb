class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.12.0/jiku-0.12.0-macos-arm64.tar.gz"
      sha256 "8c50701ee82695298a71a70e102ccd36587b501004341bea875e6c7cc038fac3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.12.0/jiku-0.12.0-linux-arm64.tar.gz"
      sha256 "cee10dc8c4c869bb4a46b4e43a92d7c79e89dc27a36a97f11c0bbab144c22f7d"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.12.0/jiku-0.12.0-linux-x86-64.tar.gz"
      sha256 "c0b2775fc6cbdfde74df9b01bd87208bba0e3524ed87141f22fb08fc5959fd5d"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
