class Jiku < Formula
  desc "Queries and changes JSON on the command line, after jq"
  homepage "https://github.com/saru-lang/jiku"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.2/jiku-0.4.2-macos-arm64.tar.gz"
      sha256 "6269c619ee7f458d10667928f0aa534a7f0b47945d6a328e001b235bf236d3e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.2/jiku-0.4.2-linux-arm64.tar.gz"
      sha256 "d69f010169237f0fe8e51cec4d8c9b6fe707ae49c4e994c00d130aff552d8267"
    end
    on_intel do
      url "https://github.com/saru-lang/jiku/releases/download/v0.4.2/jiku-0.4.2-linux-x86-64.tar.gz"
      sha256 "a0a575c166c809725cec5d97834cbf14e8872bd9fe9bad009ffc647be92dc1d2"
    end
  end

  def install
    bin.install "jiku"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jiku .a", '{"a":2}', 0)
  end
end
