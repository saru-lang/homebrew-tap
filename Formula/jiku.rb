class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.4/jiku-0.4.4-macos-arm64.tar.gz"
      sha256 "9d18987c13f1adf7664e6ad4efe12b366a3ac802828069ef7fdd53d29bc8ae41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.4/jiku-0.4.4-linux-arm64.tar.gz"
      sha256 "8c2daa4d9ef14d5a1658f895a9c5bb3ff227c4b8feb9d00e7737c7747ba478c3"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.4/jiku-0.4.4-linux-x86-64.tar.gz"
      sha256 "885303477db3c5b62195694e134fdc864a00c6479f80b3cd03ef0f1ebb8e68fa"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
