class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.0/jiku-0.1.0-macos-arm64.tar.gz"
      sha256 "33154aa0908fcd215d27cd675499ddb4c9bcc806581e4e57d55a1ed4a9fc2fde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.0/jiku-0.1.0-linux-arm64.tar.gz"
      sha256 "d63892637f11cc7e8c632862d83b10ee6da28c255f6b536310800a02a7ea5498"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.1.0/jiku-0.1.0-linux-x86-64.tar.gz"
      sha256 "4bc99b08cb8da7de343a320f8474ca0516913c9b89f7f9686e1372d9829711b1"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
