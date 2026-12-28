class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.3/jiku-0.4.3-macos-arm64.tar.gz"
      sha256 "926fb498272d7f75a517c91b3af75cdd281377147ef4e936d316d309c2e63b60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.3/jiku-0.4.3-linux-arm64.tar.gz"
      sha256 "8a173ddb715aa1c3ed354db9d2420798390f86fd9f803ea9658a81e4a1cb2854"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.3/jiku-0.4.3-linux-x86-64.tar.gz"
      sha256 "e57a1253cc446015e2bfb892fb7976e8f898c57f1a7c628098002f2ac2eb5243"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
