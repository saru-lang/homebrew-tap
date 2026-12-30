class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.13.0/jiku-0.13.0-macos-arm64.tar.gz"
      sha256 "2c6e39b22a2aaecefc96789db97d46b4c99708de26f0abde8440588ba63ad980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.13.0/jiku-0.13.0-linux-arm64.tar.gz"
      sha256 "629ae5e0090ec454af895372fd194d40df6f1089a41fcd9651c48d6e156a191c"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.13.0/jiku-0.13.0-linux-x86-64.tar.gz"
      sha256 "a60b3ea71669c70e0104ae8220f169c09e21f1caa3345b9c797b2367c0125659"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
