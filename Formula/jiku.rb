class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.11.0/jiku-0.11.0-macos-arm64.tar.gz"
      sha256 "c36ca0360c79af50ac987c53665eb4b47843455befeeb53ee5b2704e8a29035e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.11.0/jiku-0.11.0-linux-arm64.tar.gz"
      sha256 "011bcb6f0a663c2c3c3c39f80c60b5e25a13ea41e829da3e8c687510202a7e98"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.11.0/jiku-0.11.0-linux-x86-64.tar.gz"
      sha256 "e33523f3c1f0852bbf53d0f4d8416c2144dba232b0d0a2e1ffd990524abf6e06"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
