class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.5.0/jiku-0.5.0-macos-arm64.tar.gz"
      sha256 "3dba07a2243de5569ceb5a0863bae509f1d013dfad46d1051eb2df5943d7b457"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.5.0/jiku-0.5.0-linux-arm64.tar.gz"
      sha256 "fcfeae540bd46c717aea40bfcd467ff05edb7505af009add28e88363edec617f"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.5.0/jiku-0.5.0-linux-x86-64.tar.gz"
      sha256 "7dd844aa8e41c34084e6f9a1972c6e9d90da49a629f6fcc10671a6ee6170f35e"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
