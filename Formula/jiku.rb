class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.1/jiku-0.4.1-macos-arm64.tar.gz"
      sha256 "11ba178ceb7c8480f606a51c416450fe754ac99c976a1e6b4b435871cc56b3d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.1/jiku-0.4.1-linux-arm64.tar.gz"
      sha256 "22696e5076a4321b311aabfddcd2ff4d6a147c51960b2edd62aa2f70b3240060"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.1/jiku-0.4.1-linux-x86-64.tar.gz"
      sha256 "8bab3837d75083cb75059d2500e4d67aab6171af4d1ae803359bd164e95ea554"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
